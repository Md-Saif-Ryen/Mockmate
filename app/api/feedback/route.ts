import { NextResponse } from "next/server";
import { generateAIResponse } from "@/src/lib/ai/aiRouter";

export async function POST(req: Request) {
  const body = await req.json();

  const prompt = `
Analyze interview answer.

Question:
${body.question}

Answer:
${body.answer}

Give:
1. Score
2. Technical Analysis
3. Communication
4. Improvements
5. Confidence Level
`;

  const data = await generateAIResponse("feedback", prompt);

  return NextResponse.json({
    success: true,
    data,
  });
}
