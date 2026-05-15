"use client";

import { motion } from "framer-motion";

const transcript = [
  {
    speaker: "AI",
    text: "Tell me about a time you solved a complex technical challenge.",
  },
  {
    speaker: "You",
    text: "I led a migration to a scalable event-driven architecture...",
  },
  { speaker: "AI", text: "How did you measure success and handle risk?" },
  {
    speaker: "You",
    text: "We tracked throughput, latency, and error rates while aligning with stakeholder goals.",
  },
];

const feedback = [
  {
    title: "Pacing",
    detail: "Maintain calmer speech during explanations.",
    status: "Good",
  },
  {
    title: "Technical Depth",
    detail: "Add more system tradeoffs for backend design.",
    status: "Needs action",
  },
  {
    title: "Confidence",
    detail: "Your tone improved after 2 minutes.",
    status: "Strong",
  },
  {
    title: "Clarify",
    detail: "Simplify the final summary for the interviewer.",
    status: "Watch",
  },
];

export default function InterviewRoomPage() {
  return (
    <div className="min-h-screen bg-[radial-gradient(circle_at_top,_rgba(56,189,248,0.14),transparent_20%),radial-gradient(circle_at_bottom_right,_rgba(59,130,246,0.14),transparent_18%),#05070f] text-white">
      <div className="mx-auto flex min-h-screen max-w-[1700px] flex-col gap-6 px-5 py-6 xl:px-8">
        <header className="glass rounded-[2rem] border border-white/10 p-5 shadow-[0_30px_80px_rgba(0,0,0,0.22)] backdrop-blur-xl">
          <div className="flex flex-col gap-4 lg:flex-row lg:items-center lg:justify-between">
            <div>
              <p className="text-xs uppercase tracking-[0.28em] text-slate-400">
                AI Interview Room
              </p>
              <h1 className="mt-2 text-3xl font-semibold text-white sm:text-4xl">
                Experience a realistic interview simulation.
              </h1>
            </div>
            <div className="flex flex-col gap-3 sm:flex-row sm:items-center">
              <div className="rounded-3xl bg-slate-950/80 px-4 py-3 text-sm text-slate-300 shadow-[0_16px_40px_rgba(15,23,42,0.5)]">
                <p className="text-xs uppercase tracking-[0.24em] text-slate-500">
                  Live timer
                </p>
                <p className="mt-2 text-2xl font-semibold text-white">
                  00:12:34
                </p>
              </div>
              <button className="inline-flex items-center justify-center rounded-3xl bg-gradient-to-r from-blue-500 via-sky-500 to-indigo-500 px-5 py-3 text-sm font-semibold text-white transition hover:brightness-110">
                End Interview
              </button>
            </div>
          </div>
        </header>

        <main className="grid gap-6 xl:grid-cols-[1.4fr_0.9fr]">
          <section className="space-y-6">
            <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_30px_80px_rgba(0,0,0,0.22)]">
              <div className="grid gap-6 xl:grid-cols-[1.3fr_0.7fr]">
                <div className="space-y-6">
                  <div className="rounded-[2rem] bg-[#0d1220]/90 p-6 shadow-[0_18px_50px_rgba(15,23,42,0.4)]">
                    <div className="flex flex-col gap-5 md:flex-row md:items-center md:justify-between">
                      <div>
                        <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                          AI interviewer
                        </p>
                        <h2 className="mt-2 text-2xl font-semibold text-white">
                          Virtual interviewer ready
                        </h2>
                      </div>
                      <div className="flex items-center gap-3 rounded-full bg-slate-950/70 px-4 py-2 text-sm text-slate-200">
                        <span className="h-3 w-3 rounded-full bg-emerald-400 animate-pulse" />
                        AI speaking
                      </div>
                    </div>
                    <div className="mt-6 grid gap-4 sm:grid-cols-2">
                      <div className="relative overflow-hidden rounded-[1.75rem] border border-white/10 bg-slate-900/80 p-4">
                        <div className="h-[260px] rounded-[1.5rem] bg-gradient-to-br from-slate-800 via-[#11131b] to-slate-950 p-4 shadow-[inset_0_0_50px_rgba(37,99,235,0.15)]">
                          <div className="flex h-full flex-col items-center justify-center gap-4">
                            <div className="flex h-24 w-24 items-center justify-center rounded-full bg-gradient-to-br from-blue-500 via-sky-400 to-indigo-500 shadow-[0_20px_40px_rgba(37,99,235,0.35)]">
                              <span className="material-symbols-outlined text-4xl">
                                smart_toy
                              </span>
                            </div>
                            <p className="text-center text-white">
                              AI Interviewer
                            </p>
                          </div>
                        </div>
                      </div>
                      <div className="grid gap-4">
                        <div className="rounded-[1.75rem] border border-white/10 bg-[#0d1220]/90 p-4">
                          <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                            Live waveform
                          </p>
                          <div className="mt-4 flex h-24 items-end justify-between gap-2">
                            {[28, 18, 32, 16, 22, 30, 20, 26].map(
                              (height, idx) => (
                                <span
                                  key={idx}
                                  className="block w-full rounded-full bg-gradient-to-t from-sky-400 via-blue-400 to-indigo-400"
                                  style={{ height: `${height}px` }}
                                />
                              ),
                            )}
                          </div>
                        </div>
                        <div className="rounded-[1.75rem] border border-white/10 bg-[#0d1220]/90 p-4">
                          <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                            Confidence meter
                          </p>
                          <div className="mt-4 flex items-end gap-3">
                            <div className="h-24 w-full overflow-hidden rounded-3xl bg-white/5">
                              <div
                                className="h-full rounded-3xl bg-gradient-to-r from-cyan-400 via-sky-400 to-blue-500"
                                style={{ width: "78%" }}
                              />
                            </div>
                            <span className="text-2xl font-semibold text-white">
                              78%
                            </span>
                          </div>
                          <p className="mt-3 text-sm text-slate-400">
                            AI predicts strong response delivery.
                          </p>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_18px_50px_rgba(15,23,42,0.35)]">
                    <div className="flex flex-col gap-4 sm:flex-row sm:items-end sm:justify-between">
                      <div>
                        <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                          Current question
                        </p>
                        <h2 className="mt-2 text-2xl font-semibold text-white">
                          Design a low-latency event ingestion pipeline.
                        </h2>
                      </div>
                      <div className="rounded-full bg-white/5 px-4 py-2 text-sm text-slate-200">
                        Priority: High
                      </div>
                    </div>
                    <p className="mt-5 text-sm leading-7 text-slate-300">
                      Explain the architecture, key components, and how you
                      would ensure reliable ingestion under burst load.
                    </p>
                    <div className="mt-6 grid gap-4 sm:grid-cols-2">
                      <div className="rounded-3xl bg-slate-950/70 p-4">
                        <p className="text-xs uppercase tracking-[0.24em] text-slate-500">
                          Time remaining
                        </p>
                        <p className="mt-3 text-4xl font-semibold text-white">
                          08:20
                        </p>
                      </div>
                      <div className="rounded-3xl bg-gradient-to-r from-blue-500/20 via-sky-500/20 to-indigo-500/20 p-4">
                        <p className="text-xs uppercase tracking-[0.24em] text-slate-400">
                          Tip
                        </p>
                        <p className="mt-3 text-sm text-slate-200">
                          Start with the event producer and work backwards to
                          storage and monitoring.
                        </p>
                      </div>
                    </div>
                  </div>
                </div>

                <div className="space-y-6">
                  <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_18px_50px_rgba(15,23,42,0.35)]">
                    <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                      Webcam preview
                    </p>
                    <div className="mt-4 overflow-hidden rounded-[1.75rem] border border-white/10 bg-[#0f1223]/80 p-4">
                      <div className="relative aspect-video overflow-hidden rounded-[1.5rem] bg-slate-950/90">
                        <div className="absolute inset-0 bg-[radial-gradient(circle_at_center,_rgba(59,130,246,0.24),transparent_35%),linear-gradient(180deg,rgba(255,255,255,0.04),transparent)]" />
                        <div className="absolute left-4 top-4 rounded-3xl border border-white/10 bg-white/5 px-3 py-2 text-xs uppercase tracking-[0.24em] text-slate-200">
                          Live preview
                        </div>
                        <div className="absolute inset-x-0 bottom-4 flex items-center justify-center gap-3 text-sm text-slate-300">
                          <span className="h-2 w-2 rounded-full bg-emerald-400 animate-pulse" />
                          Recording
                        </div>
                      </div>
                    </div>
                  </div>

                  <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_18px_50px_rgba(15,23,42,0.35)]">
                    <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                      Essential metrics
                    </p>
                    <div className="mt-5 grid gap-4 sm:grid-cols-2">
                      <div className="rounded-3xl bg-slate-950/75 p-4">
                        <p className="text-sm uppercase tracking-[0.18em] text-slate-500">
                          Response time
                        </p>
                        <p className="mt-3 text-3xl font-semibold text-white">
                          4.2s
                        </p>
                      </div>
                      <div className="rounded-3xl bg-slate-950/75 p-4">
                        <p className="text-sm uppercase tracking-[0.18em] text-slate-500">
                          Clarity
                        </p>
                        <p className="mt-3 text-3xl font-semibold text-white">
                          87%
                        </p>
                      </div>
                      <div className="rounded-3xl bg-slate-950/75 p-4">
                        <p className="text-sm uppercase tracking-[0.18em] text-slate-500">
                          Insight depth
                        </p>
                        <p className="mt-3 text-3xl font-semibold text-white">
                          78%
                        </p>
                      </div>
                      <div className="rounded-3xl bg-slate-950/75 p-4">
                        <p className="text-sm uppercase tracking-[0.18em] text-slate-500">
                          Calmness
                        </p>
                        <p className="mt-3 text-3xl font-semibold text-white">
                          91%
                        </p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </section>

          <aside className="space-y-6">
            <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_30px_80px_rgba(0,0,0,0.22)]">
              <div className="flex items-center justify-between gap-4">
                <div>
                  <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                    Real-time feedback
                  </p>
                  <h2 className="mt-2 text-2xl font-semibold text-white">
                    AI coach
                  </h2>
                </div>
                <span className="rounded-full bg-gradient-to-r from-sky-400/15 to-blue-500/15 px-3 py-2 text-sm text-slate-200">
                  Live
                </span>
              </div>
              <div className="mt-6 space-y-4">
                {feedback.map((item) => (
                  <div
                    key={item.title}
                    className="rounded-3xl bg-slate-950/70 p-4"
                  >
                    <div className="flex items-center justify-between gap-3">
                      <div>
                        <p className="font-semibold text-white">{item.title}</p>
                        <p className="mt-1 text-sm text-slate-400">
                          {item.detail}
                        </p>
                      </div>
                      <span
                        className={`rounded-full px-3 py-1 text-xs uppercase tracking-[0.18em] ${item.status === "Strong" ? "bg-emerald-500/15 text-emerald-200" : item.status === "Needs action" ? "bg-amber-500/15 text-amber-200" : "bg-sky-500/15 text-sky-200"}`}
                      >
                        {item.status}
                      </span>
                    </div>
                  </div>
                ))}
              </div>
            </div>

            <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_30px_80px_rgba(0,0,0,0.22)]">
              <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                Transcript
              </p>
              <div className="mt-5 space-y-3 rounded-[1.75rem] bg-[#0d1220]/90 p-4">
                {transcript.map((line, index) => (
                  <div
                    key={index}
                    className="rounded-3xl border border-white/10 p-4"
                  >
                    <p className="text-xs uppercase tracking-[0.2em] text-slate-500">
                      {line.speaker}
                    </p>
                    <p className="mt-2 text-sm leading-7 text-slate-300">
                      {line.text}
                    </p>
                  </div>
                ))}
              </div>
            </div>

            <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_30px_80px_rgba(0,0,0,0.22)]">
              <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                Quick controls
              </p>
              <div className="mt-5 grid gap-3">
                <button className="rounded-3xl bg-gradient-to-r from-blue-500 via-sky-500 to-indigo-500 px-5 py-4 text-sm font-semibold text-white transition hover:brightness-110">
                  Pause Simulation
                </button>
                <button className="rounded-3xl bg-white/5 px-5 py-4 text-sm font-semibold text-slate-200 transition hover:bg-white/10">
                  Review transcripts
                </button>
              </div>
            </div>
          </aside>
        </main>
      </div>
    </div>
  );
}
