import { NextRequest, NextResponse } from "next/server";
import { proxyStockTransfers } from "@/lib/pharmacy-stock-transfers";

export const dynamic = "force-dynamic";

const TRANSFER_ID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export async function GET(request: NextRequest, context: { params: Promise<{ id: string }> }) {
  const { id } = await context.params;
  if (!TRANSFER_ID.test(id)) return NextResponse.json({ error: "Invalid transfer id." }, { status: 400 });
  return proxyStockTransfers(request, "GET", `/${encodeURIComponent(id)}`);
}

export async function PUT(request: NextRequest, context: { params: Promise<{ id: string }> }) {
  const { id } = await context.params;
  if (!TRANSFER_ID.test(id)) return NextResponse.json({ error: "Invalid transfer id." }, { status: 400 });
  return proxyStockTransfers(request, "PUT", `/${encodeURIComponent(id)}`);
}
