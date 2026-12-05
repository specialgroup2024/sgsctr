import { NextRequest, NextResponse } from "next/server";
import { SESSION_COOKIE } from "@/lib/auth";
import { isSameOriginRequest } from "@/lib/request-origin";
export const dynamic = "force-dynamic";
export async function POST(request: NextRequest) { const base = request.nextUrl.origin; if (!isSameOriginRequest(request)) return NextResponse.json({ error: "Cross-origin sign-out rejected." }, { status: 403 }); const response = NextResponse.redirect(new URL("/login?signed_out=1", base), 303); response.cookies.set(SESSION_COOKIE, "", { httpOnly: true, sameSite: "lax", path: "/", maxAge: 0 }); return response; }
