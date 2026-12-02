import { NextRequest } from "next/server";
import { proxyStockTransfers } from "@/lib/pharmacy-stock-transfers";

export const dynamic = "force-dynamic";

export async function GET(request: NextRequest) {
  const query = request.nextUrl.searchParams;
  const params = new URLSearchParams();
  for (const key of ["sourceLocationId", "destinationLocationId", "status", "page", "pageSize"]) {
    const value = query.get(key);
    if (value) params.set(key, value);
  }
  const search = params.toString();
  return proxyStockTransfers(request, "GET", search ? `/?${search}` : "/");
}

export async function POST(request: NextRequest) {
  return proxyStockTransfers(request, "POST");
}
