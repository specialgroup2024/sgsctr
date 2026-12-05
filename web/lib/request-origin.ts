import type { NextRequest } from "next/server";

/**
 * Validate browser writes against the origin used for this request.
 *
 * Do not compare against WEB_BASE_URL: one deployment can legitimately be
 * reached through localhost, a LAN address, or a public hostname. The browser
 * Origin must match the request URL origin; absent, opaque, malformed and
 * cross-origin values fail closed.
 *

 * The request URL origin includes scheme, hostname and effective port.

 * Reverse proxies must preserve the external Host and scheme when forwarding
 * requests to Next.js. Never trust arbitrary client-supplied forwarding headers.
 */
export function isSameOriginRequest(request: NextRequest): boolean {
  const suppliedOrigin = request.headers.get("origin");
  if (!suppliedOrigin || suppliedOrigin === "null") return false;

  try {
    const origin = new URL(suppliedOrigin);
    const requestOrigin = new URL(request.url);
    if (origin.origin !== suppliedOrigin) return false;
    return origin.origin === requestOrigin.origin;
  } catch {
    return false;
  }
}
