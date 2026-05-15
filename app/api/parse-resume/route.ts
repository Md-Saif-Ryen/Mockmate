// app/api/parse-resume/route.ts - Updated with correct models

import { NextResponse } from "next/server";
import { GoogleGenerativeAI } from "@google/generative-ai";
import { getServerSession } from "next-auth";

const GEMINI_API_KEY = process.env.GOOGLE_GEMINI_API_KEY;
const genAI = new GoogleGenerativeAI(GEMINI_API_KEY || "");

async function extractTextFromFile(file: File): Promise<string> {
  const buffer = Buffer.from(await file.arrayBuffer());
  let text = buffer.toString("utf-8");
  text = text.replace(/\s+/g, " ").trim();

  // If binary/PDF, extract readable parts
  if (text.includes("%PDF")) {
    const readable = text.match(
      /[A-Za-z0-9\s\.\,\-\_\@\+\#\$\%\&\*\(\)\[\]\{\}\<\>\?\/\\\|\!\~\`\;\:\'\"\,]{3,}/g,
    );
    text = readable ? readable.join(" ") : "";
  }

  return text.substring(0, 8000);
}

export async function POST(request: Request) {
  try {
    const session = await getServerSession();
    if (!session) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const formData = await request.formData();
    const file = formData.get("resume") as File;
    const useAI = formData.get("useAI") === "true";

    if (!file) {
      return NextResponse.json({ error: "No file uploaded" }, { status: 400 });
    }

    console.log("📄 Processing:", file.name);
    console.log("🤖 Using AI:", useAI);

    if (!useAI || !GEMINI_API_KEY) {
      return NextResponse.json({ success: true, data: {}, method: "skipped" });
    }

    let fileContent = await extractTextFromFile(file);

    if (!fileContent || fileContent.length < 50) {
      return NextResponse.json({
        success: false,
        error: "Could not extract text",
        data: {},
      });
    }

    console.log("📝 Text length:", fileContent.length);

    // ✅ CORRECT MODEL NAMES FOR FREE TIER
    // Try these models in order - pick one that works:
    // "gemini-pro" - Most compatible with free tier
    // "gemini-1.0-pro" - Legacy but works
    // "gemini-1.5-pro" - Newer but might not be available

    const model = genAI.getGenerativeModel({ model: "gemini-pro" });

    const prompt = `Extract information from this resume. Return ONLY JSON:

Resume: ${fileContent.substring(0, 4000)}

Return JSON:
{
  "personalInfo": {"fullName": "", "email": "", "phone": "", "location": "", "linkedin": ""},
  "workExperience": [{"title": "", "company": "", "responsibilities": []}],
  "education": [{"degree": "", "institution": "", "fieldOfStudy": ""}],
  "skills": []
}`;

    console.log("🤖 Calling Gemini with model: gemini-pro");

    const result = await model.generateContent(prompt);
    const response = await result.response;
    const text = response.text();

    console.log("✅ Response received");

    // Extract JSON
    const jsonMatch = text.match(/\{[\s\S]*\}/);
    if (!jsonMatch) {
      return NextResponse.json({
        success: false,
        error: "No JSON found",
        data: {},
      });
    }

    const parsedData = JSON.parse(jsonMatch[0]);

    // Add session data
    if (!parsedData.personalInfo) parsedData.personalInfo = {};
    if (!parsedData.personalInfo.email && session.user?.email) {
      parsedData.personalInfo.email = session.user.email;
    }

    return NextResponse.json({ success: true, data: parsedData });
  } catch (error: any) {
    console.error("❌ Error:", error.message);
    return NextResponse.json({
      success: false,
      error: error.message,
      data: {},
    });
  }
}
