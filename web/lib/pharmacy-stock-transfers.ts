import { NextRequest, NextResponse } from "next/server";
import { SESSION_COOKIE, apiBaseUrl, cookieOptions, readSession, refreshSession, seal } from "@/lib/auth";

export type StockTransferMethod = "GET" | "POST" | "PUT";
export type StockTransferAction = "submit" | "send-for-approval" | "approve" | "reject" | "cancel";

const TRANSFER_ACTIONS: readonly StockTransferAction[] = ["submit", "send-for-approval", "approve", "reject", "cancel"];

export function isStockTransferAction(value: string): value is StockTransferAction {
  return (TRANSFER_ACTIONS as readonly string[]).includes(value);
}

function sameOrigin(request: NextRequest) {
  const origin = request.headers.get("origin");
  return origin === (process.env.WEB_BASE_URL ?? "http://localhost:3000").replace(/\/$/, "");
}

export async function proxyStockTransfers(request: NextRequest, method: StockTransferMethod, path = "/") {
  if (method !== "GET" && !sameOrigin(request))
    return NextResponse.json({ error: "Cross-origin request rejected." }, { status: 403 });
  const session = await readSession();
  if (!session) return NextResponse.json({ error: "Authentication required." }, { status: 401 });
  const valid = await refreshSession(session);
  if (!valid) {
    const response = NextResponse.json({ error: "Session expired." }, { status: 401 });
    response.cookies.delete(SESSION_COOKIE);
    return response;
  }
  let body: unknown;
  if (method !== "GET") {
    body = await request.json().catch(() => null);
    if (!body) return NextResponse.json({ error: "Invalid request body." }, { status: 400 });
  }
  let upstream: Response;
  try {
    upstream = await fetch(`${apiBaseUrl}/api/v1/pharmacy/inventory/stock-transfers${path}`, {
      method,
      headers: {
        authorization: `Bearer ${valid.accessToken}`,
        ...(method !== "GET" ? { "content-type": "application/json" } : {})
      },
      ...(method !== "GET" ? { body: JSON.stringify(body) } : {}),
      cache: "no-store",
      signal: AbortSignal.timeout(8000)
    });
  } catch {
    return NextResponse.json({ error: "The stock-transfer API is unavailable." }, { status: 503 });
  }
  const payload = upstream.status === 204 ? null : await upstream.json().catch(() => null);
  const response = payload === null ? new NextResponse(null, { status: upstream.status }) :
    NextResponse.json(payload, { status: upstream.status });
  if (valid.accessToken !== session.accessToken)
    response.cookies.set(SESSION_COOKIE, await seal(valid as unknown as Record<string, unknown>, 8 * 60 * 60), cookieOptions(8 * 60 * 60));
  return response;
}
