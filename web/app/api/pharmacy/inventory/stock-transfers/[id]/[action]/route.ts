import { NextRequest, NextResponse } from "next/server";
import { isStockTransferAction, proxyStockTransfers } from "@/lib/pharmacy-stock-transfers";

export const dynamic = "force-dynamic";

const TRANSFER_ID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export async function POST(request: NextRequest, context: { params: Promise<{ id: string; action: string }> }) {
  const { id, action } = await context.params;
  if (!TRANSFER_ID.test(id)) return NextResponse.json({ error: "Invalid transfer id." }, { status: 400 });
  if (!isStockTransferAction(action)) return NextResponse.json({ error: "Unsupported transfer action." }, { status: 400 });
  return proxyStockTransfers(request, "POST", `/${encodeURIComponent(id)}/${action}`);
}
