#!/usr/bin/env bash
set -euo pipefail

API_BASE="${SGSCTR_API_BASE_URL:-http://127.0.0.1:8080}"
EMAIL="${BOOTSTRAP_ADMIN_EMAIL:?BOOTSTRAP_ADMIN_EMAIL is required}"
PASSWORD="${BOOTSTRAP_ADMIN_PASSWORD:?BOOTSTRAP_ADMIN_PASSWORD is required}"

fail() { echo "ERROR: $*" >&2; exit 1; }
request() {
  local method="$1" url="$2" payload="${3:-}" output status
  output="$(mktemp)"
  if [[ -n "$payload" ]]; then
    status="$(curl --connect-timeout 3 --max-time 15 --silent --show-error --output "$output" --write-out '%{http_code}' \
      -X "$method" -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
      --data "$payload" "$API_BASE$url")"
  else
    status="$(curl --connect-timeout 3 --max-time 15 --silent --show-error --output "$output" --write-out '%{http_code}' \
      -H "Authorization: Bearer $TOKEN" "$API_BASE$url")"
  fi
  RESPONSE="$(cat "$output")"
  rm -f "$output"
  [[ "$status" == 200 || "$status" == 201 ]] || fail "$method $url returned HTTP $status: $RESPONSE"
}

echo "Authenticating technical acceptance user..."
LOGIN="$(curl --connect-timeout 3 --max-time 15 --silent --show-error --fail \
  -H 'Content-Type: application/json' -d "$(jq -n --arg email "$EMAIL" --arg password "$PASSWORD" '{email:$email,password:$password}')" \
  "$API_BASE/api/v1/auth/login?useCookies=false")"
TOKEN="$(printf '%s' "$LOGIN" | jq -r '.accessToken // empty')"
[[ -n "$TOKEN" ]] || fail "API login did not return an access token."

SUFFIX="$(date +%s)-${RANDOM}"
echo "Creating isolated draft supplier and assurance request..."
SUPPLIER_PAYLOAD="$(jq -n --arg code "CI-ASSURE-$SUFFIX" '{code:$code,displayName:"CI Assurance Persistence Supplier",changeReason:"Automated persistence acceptance only"}')"
request POST "/api/v1/pharmacy/suppliers/" "$SUPPLIER_PAYLOAD"
SUPPLIER_ID="$(printf '%s' "$RESPONSE" | jq -r '.id // empty')"
[[ -n "$SUPPLIER_ID" ]] || fail "Supplier create response did not include id."
ASSURANCE_PAYLOAD="$(jq -n '{caseType:"PurchasingEligibilityEvaluation",reason:"CI persistence check; not an eligibility decision",scopeReference:"CI-only",evidenceId:null}')"
request POST "/api/v1/pharmacy/suppliers/$SUPPLIER_ID/assurance-cases" "$ASSURANCE_PAYLOAD"
ASSURANCE_ID="$(printf '%s' "$RESPONSE" | jq -r '.id // empty')"
[[ -n "$ASSURANCE_ID" ]] || fail "Assurance create response did not include id."
printf '%s' "$RESPONSE" | jq -e '.status == "Blocked" and .blockerCode == "POLICY_AND_QUALIFICATION_NOT_APPROVED"' >/dev/null \
  || fail "Purchasing eligibility request did not remain blocked: $RESPONSE"
request GET "/api/v1/pharmacy/suppliers/$SUPPLIER_ID/assurance-cases"
printf '%s' "$RESPONSE" | jq -e --arg id "$ASSURANCE_ID" 'any(.[]; .id == $id and .status == "Blocked" and .caseType == "PurchasingEligibilityEvaluation")' >/dev/null \
  || fail "Supplier assurance request was not persisted/reloaded in blocked state."
echo "ok - supplier assurance request persisted and remains blocked"

echo "Creating isolated draft receipt and observation..."
request GET "/api/v1/organization"
LOCATION_ID="$(printf '%s' "$RESPONSE" | jq -r '[.locations[] | select(.sectorCode == "PHARMACIES" and .isActive == true) | .id][0] // empty')"
[[ -n "$LOCATION_ID" ]] || fail "No active Pharmacy location is available for the receipt draft test."
PRODUCT_PAYLOAD="$(jq -n --arg name "CI receipt persistence product $SUFFIX" '{displayName:$name}')"
request POST "/api/v1/pharmacy/catalogue/products" "$PRODUCT_PAYLOAD"
PRODUCT_ID="$(printf '%s' "$RESPONSE" | jq -r '.id // empty')"
[[ -n "$PRODUCT_ID" ]] || fail "Draft catalogue product create response did not include id."
UNIT_PAYLOAD="$(jq -n --arg code "C$(printf '%s' "$SUFFIX" | tr -cd 'A-Z0-9' | cut -c1-12)" '{code:$code,name:"CI persistence unit"}')"
request POST "/api/v1/pharmacy/catalogue/units" "$UNIT_PAYLOAD"
UNIT_ID="$(printf '%s' "$RESPONSE" | jq -r '.id // empty')"
[[ -n "$UNIT_ID" ]] || fail "Unit create response did not include id."
RECEIPT_PAYLOAD="$(jq -n --arg location "$LOCATION_ID" --arg product "$PRODUCT_ID" --arg unit "$UNIT_ID" --arg ref "CI-RECEIPT-$SUFFIX" '{locationId:$location,supplierReference:$ref,deliveryReference:null,changeReason:"Automated persistence acceptance only",lines:[{productId:$product,unitId:$unit,quantity:2,supplierItemReference:null}]}')"
request POST "/api/v1/pharmacy/inventory/receipt-drafts/" "$RECEIPT_PAYLOAD"
RECEIPT_ID="$(printf '%s' "$RESPONSE" | jq -r '.id // empty')"
[[ -n "$RECEIPT_ID" ]] || fail "Receipt draft create response did not include id."
printf '%s' "$RESPONSE" | jq -e '.status == "Draft" and .stockPosted == false' >/dev/null \
  || fail "Receipt draft unexpectedly changed stock state: $RESPONSE"
OBSERVATION_PAYLOAD="$(jq -n --arg note "CI observation persistence check $SUFFIX" '{note:$note}')"
request POST "/api/v1/pharmacy/inventory/receipt-drafts/$RECEIPT_ID/observations" "$OBSERVATION_PAYLOAD"
OBSERVATION_ID="$(printf '%s' "$RESPONSE" | jq -r '.id // empty')"
[[ -n "$OBSERVATION_ID" ]] || fail "Observation create response did not include id."
request GET "/api/v1/pharmacy/inventory/receipt-drafts/$RECEIPT_ID/observations"
printf '%s' "$RESPONSE" | jq -e --arg id "$OBSERVATION_ID" --arg note "CI observation persistence check $SUFFIX" 'any(.[]; .id == $id and .note == $note)' >/dev/null \
  || fail "Receiving observation was not persisted/reloaded."
request GET "/api/v1/pharmacy/inventory/receipt-drafts/$RECEIPT_ID"
printf '%s' "$RESPONSE" | jq -e '.status == "Draft" and (.lines | length) == 1' >/dev/null \
  || fail "Receipt draft changed state or its line did not persist."
echo "ok - receiving observation persisted; receipt remains Draft and non-posting"
echo "Pharmacy Inventory persistence smoke tests passed."
