import { NextResponse } from "next/server";
import  {generateAIResponse}  from "@/src/lib/ai/aiRouter";

export async function POST(req: Request) {
  const body = await req.json();

  const prompt = `
Generate 10 interview questions.

Role: ${body.role}
Experience: ${body.level}
Difficulty: ${body.difficulty}

Return clean JSON.
`;

  const data = await generateAIResponse("questions", prompt);

  return NextResponse.json({
    success: true,
    data,
  });
}
