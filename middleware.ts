import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";

const rateLimit = new Map<string, { count: number; resetTime: number }>();

export function middleware(request: NextRequest) {
  // Only apply rate limiting to parse-resume API
  if (request.nextUrl.pathname === "/api/parse-resume") {
    const ip =
      request.headers.get("x-forwarded-for")?.split(",")[0] ||
      request.headers.get("x-real-ip") ||
      "anonymous";

    const now = Date.now();
    const windowMs = 60 * 1000; // 1 minute
    const maxRequests = 10; // Increased to 10 requests per minute

    const record = rateLimit.get(ip);

    if (record) {
      if (now > record.resetTime) {
        rateLimit.set(ip, { count: 1, resetTime: now + windowMs });
      } else if (record.count >= maxRequests) {
        return NextResponse.json(
          { error: "Too many requests. Please wait a moment." },
          { status: 429 },
        );
      } else {
        record.count++;
        rateLimit.set(ip, record);
      }
    } else {
      rateLimit.set(ip, { count: 1, resetTime: now + windowMs });
    }
  }

  return NextResponse.next();
}

export const config = {
  matcher: ["/api/parse-resume/:path*"],
};
