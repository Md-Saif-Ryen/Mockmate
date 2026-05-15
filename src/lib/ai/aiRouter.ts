import { openai } from "./openai";
import { geminiModel } from "./gemini";

type TaskType = "questions" | "feedback" | "resume" | "interview" | "summary";

export async function generateAIResponse(task: TaskType, prompt: string) {
  // Cheap Tasks → Gemini
  if (task === "questions" || task === "resume" || task === "summary") {
    const result = await geminiModel.generateContent(prompt);

    return result.response.text();
  }

  // Important Tasks → OpenAI
  const response = await openai.chat.completions.create({
    model: "gpt-4.1-mini",
    messages: [
      {
        role: "user",
        content: prompt,
      },
    ],
  });

  return response.choices[0].message.content;
}
