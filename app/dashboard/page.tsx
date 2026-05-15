"use client";

import { useEffect } from "react";
import { useSession } from "next-auth/react";
import { useRouter } from "next/navigation";
import { motion } from "framer-motion";

const navigation = [
  "Overview",
  "Progress",
  "Performance",
  "Recommendations",
  "History",
  "Settings",
];

const strengths = [
  {
    name: "System Design",
    score: 92,
    color: "from-sky-400 via-blue-500 to-indigo-500",
  },
  {
    name: "Behavioral",
    score: 87,
    color: "from-cyan-400 via-sky-400 to-blue-600",
  },
  {
    name: "Problem Solving",
    score: 81,
    color: "from-violet-400 via-fuchsia-500 to-pink-500",
  },
  {
    name: "Communication",
    score: 78,
    color: "from-sky-300 via-cyan-400 to-sky-500",
  },
];

const weakAreas = [
  {
    skill: "Algorithm Complexity",
    level: "High",
    trend: "Improve with timed practice",
  },
  {
    skill: "Behavioral Narratives",
    level: "Medium",
    trend: "Add STAR structure to answers",
  },
  {
    skill: "System Scalability",
    level: "Medium",
    trend: "Review distributed design patterns",
  },
];

const history = [
  {
    company: "Nimbus AI",
    role: "SDE II",
    score: 89,
    date: "May 9, 2026",
    outcome: "Invite",
  },
  {
    company: "QuantumFi",
    role: "Backend Engineer",
    score: 74,
    date: "Apr 28, 2026",
    outcome: "Feedback",
  },
  {
    company: "Apollo Labs",
    role: "Product Engineer",
    score: 92,
    date: "Apr 17, 2026",
    outcome: "Offer",
  },
  {
    company: "SignalWave",
    role: "Full Stack",
    score: 80,
    date: "Mar 31, 2026",
    outcome: "Follow-up",
  },
];

const dailyStreak = [
  { day: "Mon", active: true },
  { day: "Tue", active: true },
  { day: "Wed", active: true },
  { day: "Thu", active: true },
  { day: "Fri", active: true },
  { day: "Sat", active: false },
  { day: "Sun", active: false },
];

const skillHeatmap = [
  { name: "Tech", value: 95 },
  { name: "Culture", value: 80 },
  { name: "Leadership", value: 68 },
  { name: "Coding", value: 88 },
  { name: "Communication", value: 74 },
  { name: "Strategy", value: 62 },
  { name: "Speed", value: 70 },
  { name: "Accuracy", value: 83 },
];

function CircularProgress({
  label,
  value,
  accent,
}: {
  label: string;
  value: number;
  accent: string;
}) {
  return (
    <div className="glass rounded-3xl border border-white/10 p-5 text-center">
      <div className="relative mx-auto h-40 w-40 rounded-full bg-white/5 p-4 shadow-[0_20px_80px_rgba(0,0,0,0.18)]">
        <div
          className="absolute inset-0 rounded-full"
          style={{
            background: `conic-gradient(${accent} ${value * 3.6}deg, rgba(255,255,255,0.06) 0deg)`,
          }}
        />
        <div className="relative flex h-full w-full items-center justify-center rounded-full bg-[#12131a] text-center">
          <div>
            <p className="text-4xl font-semibold text-white">{value}%</p>
            <p className="mt-1 text-sm uppercase tracking-[0.24em] text-slate-400">
              {label}
            </p>
          </div>
        </div>
      </div>
      <p className="mt-4 text-sm text-slate-300">
        AI predicted growth with focused study.
      </p>
    </div>
  );
}

export default function DashboardPage() {
  const { data: session, status } = useSession();
  const router = useRouter();

  useEffect(() => {
    // Check if user is authenticated
    if (status === "unauthenticated") {
      router.push("/credential/login");
      return;
    }
    console.log("Session data on dashboard:", session, status);

    // Check if profile is complete
    if (status === "authenticated" && session?.user) {
      const checkProfileCompletion = async () => {
        try {
          // ✅ CORRECT ENDPOINT - Note: `/api/user/profile` not `/api/users`
          const response = await fetch("/api/users/profile");
          const data = await response.json();

          console.log("Profile data response:", data);

          if (data.user && !data.user.isProfileComplete) {
            console.log("Profile incomplete, redirecting to setup...");
            // Redirect to profile setup page if profile is not complete
            router.push("/profile/setup");
          } else if (data.user && data.user.isProfileComplete) {
            console.log("Profile complete, showing dashboard");
          }
        } catch (error) {
          console.error("Error checking profile:", error);
        }
      };

      checkProfileCompletion();
    }
  }, [status, session, router]);

  // Show loading state
  if (status === "loading") {
    return (
      <div className="min-h-screen bg-[#090b12] flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-t-2 border-b-2 border-blue-500 mx-auto mb-4" />
          <p className="text-slate-400">Loading dashboard...</p>
        </div>
      </div>
    );
  }

  // Don't render dashboard if redirecting
  if (status === "unauthenticated") {
    return null;
  }

  return (
    <div className="min-h-screen bg-[radial-gradient(circle_at_top,_rgba(99,102,241,0.18),transparent_34%),radial-gradient(circle_at_bottom_right,_rgba(59,130,246,0.16),transparent_20%),#090b12] text-white">
      <div className="mx-auto flex min-h-screen max-w-[1700px] gap-6 px-5 py-6 xl:px-8">
        <aside className="hidden w-[320px] flex-col gap-6 xl:flex">
          <div className="glass rounded-3xl border border-white/10 p-6 shadow-[0_24px_80px_rgba(0,0,0,0.35)]">
            <div className="flex items-center gap-4">
              <div className="flex h-14 w-14 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-500 via-sky-500 to-indigo-500 text-2xl shadow-[0_16px_40px_rgba(59,130,246,0.35)]">
                <span className="material-symbols-outlined">insights</span>
              </div>
              <div>
                <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                  Interview AI
                </p>
                <h2 className="mt-2 text-2xl font-semibold text-white">
                  Performance Hub
                </h2>
              </div>
            </div>

            <div className="mt-8 space-y-4">
              <div className="rounded-3xl bg-slate-900/80 p-4">
                <p className="text-xs uppercase tracking-[0.22em] text-slate-500">
                  Daily Streak
                </p>
                <p className="mt-2 text-3xl font-semibold">6 days</p>
              </div>
              <div className="rounded-3xl bg-slate-900/80 p-4">
                <p className="text-xs uppercase tracking-[0.22em] text-slate-500">
                  Current Rank
                </p>
                <p className="mt-2 text-3xl font-semibold">Elite</p>
              </div>
            </div>
          </div>

          <div className="glass rounded-3xl border border-white/10 p-6 shadow-[0_24px_80px_rgba(0,0,0,0.35)]">
            <div className="mb-6 flex items-center justify-between">
              <div>
                <p className="text-sm uppercase tracking-[0.2em] text-slate-400">
                  Focus Path
                </p>
                <h3 className="mt-2 text-xl font-semibold">
                  Weak Area Analysis
                </h3>
              </div>
              <span className="text-slate-400">4 areas</span>
            </div>
            <div className="space-y-4">
              {weakAreas.map((area) => (
                <div
                  key={area.skill}
                  className="rounded-3xl bg-slate-950/60 p-4"
                >
                  <div className="flex items-center justify-between gap-3">
                    <div>
                      <p className="font-semibold text-white">{area.skill}</p>
                      <p className="mt-1 text-sm text-slate-400">
                        {area.trend}
                      </p>
                    </div>
                    <span className="rounded-full bg-blue-500/15 px-3 py-1 text-xs uppercase tracking-[0.22em] text-sky-200">
                      {area.level}
                    </span>
                  </div>
                  <div className="mt-3 h-2 overflow-hidden rounded-full bg-white/5">
                    <div
                      className="h-full rounded-full bg-gradient-to-r from-blue-400 via-sky-400 to-cyan-400"
                      style={{
                        width:
                          area.level === "High"
                            ? "84%"
                            : area.level === "Medium"
                              ? "62%"
                              : "44%",
                      }}
                    />
                  </div>
                </div>
              ))}
            </div>
          </div>

          <div className="glass rounded-3xl border border-white/10 p-6 shadow-[0_24px_80px_rgba(0,0,0,0.35)]">
            <p className="text-sm uppercase tracking-[0.2em] text-slate-400">
              Navigation
            </p>
            <nav className="mt-6 space-y-3">
              {navigation.map((item, index) => (
                <button
                  key={item}
                  className={`flex w-full items-center justify-between rounded-3xl px-4 py-3 text-left text-sm font-medium transition ${index === 0 ? "bg-gradient-to-r from-blue-500/20 to-sky-400/10 text-white" : "text-slate-300 hover:bg-white/5 hover:text-white"}`}
                >
                  <span>{item}</span>
                  <span className="material-symbols-outlined text-slate-400">
                    chevron_right
                  </span>
                </button>
              ))}
            </nav>
          </div>
        </aside>

        <main className="flex-1 space-y-6">
          <section className="grid gap-6 xl:grid-cols-[1.5fr_0.85fr]">
            <motion.div
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.5 }}
              className="glass rounded-[2rem] border border-white/10 p-8 shadow-[0_40px_80px_rgba(0,0,0,0.28)]"
            >
              <div className="flex flex-col gap-4 sm:flex-row sm:items-end sm:justify-between">
                <div>
                  <p className="text-xs uppercase tracking-[0.28em] text-slate-400">
                    AI Interview Dashboard
                  </p>
                  <h1 className="mt-3 text-4xl font-semibold text-white">
                    Master your next technical interview.
                  </h1>
                  <p className="mt-3 max-w-2xl text-sm leading-7 text-slate-300">
                    Track your interview readiness with AI-driven insights,
                    performance trends, and personalized recommendations for
                    technical and communication skills.
                  </p>
                </div>
                <div className="grid gap-3 sm:grid-cols-2">
                  <div className="rounded-3xl bg-slate-950/70 p-4 text-center">
                    <p className="text-xs uppercase tracking-[0.24em] text-slate-500">
                      Current confidence
                    </p>
                    <p className="mt-2 text-3xl font-semibold text-white">
                      92%
                    </p>
                  </div>
                  <div className="rounded-3xl bg-gradient-to-br from-blue-500 via-sky-500 to-indigo-500/90 p-4 text-center shadow-[0_24px_60px_rgba(59,130,246,0.35)]">
                    <p className="text-xs uppercase tracking-[0.24em] text-slate-100/80">
                      Streak score
                    </p>
                    <p className="mt-2 text-3xl font-semibold text-white">+6</p>
                  </div>
                </div>
              </div>

              <div className="mt-8 grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
                <div className="glass rounded-3xl border border-white/10 p-5">
                  <p className="text-sm uppercase tracking-[0.2em] text-slate-400">
                    Session intensity
                  </p>
                  <p className="mt-3 text-3xl font-semibold text-white">High</p>
                  <p className="mt-2 text-sm text-slate-400">
                    7 mock interviews this week.
                  </p>
                </div>
                <div className="glass rounded-3xl border border-white/10 p-5">
                  <p className="text-sm uppercase tracking-[0.2em] text-slate-400">
                    Coding score
                  </p>
                  <p className="mt-3 text-3xl font-semibold text-white">88</p>
                  <p className="mt-2 text-sm text-slate-400">
                    Consistency improved by 12%.
                  </p>
                </div>
                <div className="glass rounded-3xl border border-white/10 p-5">
                  <p className="text-sm uppercase tracking-[0.2em] text-slate-400">
                    Communication
                  </p>
                  <p className="mt-3 text-3xl font-semibold text-white">82</p>
                  <p className="mt-2 text-sm text-slate-400">
                    Clarity & pace are trending up.
                  </p>
                </div>
                <div className="glass rounded-3xl border border-white/10 p-5">
                  <p className="text-sm uppercase tracking-[0.2em] text-slate-400">
                    AI recommendations
                  </p>
                  <p className="mt-3 text-3xl font-semibold text-white">
                    3 new
                  </p>
                  <p className="mt-2 text-sm text-slate-400">
                    Review system design feedback.
                  </p>
                </div>
              </div>
            </motion.div>

            <motion.aside
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.55, delay: 0.1 }}
              className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_40px_80px_rgba(0,0,0,0.28)]"
            >
              <div className="flex items-center justify-between gap-4">
                <div>
                  <p className="text-sm uppercase tracking-[0.24em] text-slate-400">
                    AI Insight Panel
                  </p>
                  <h2 className="mt-2 text-2xl font-semibold text-white">
                    Recommendations
                  </h2>
                </div>
                <div className="rounded-3xl bg-white/5 px-4 py-2 text-xs uppercase tracking-[0.24em] text-slate-200">
                  Priority
                </div>
              </div>

              <div className="mt-7 space-y-5">
                <div className="rounded-3xl bg-slate-950/65 p-5">
                  <p className="font-semibold text-white">
                    Improve response structure
                  </p>
                  <p className="mt-2 text-sm text-slate-400">
                    Use STAR-based stories for behavioral answers to boost
                    clarity and confidence.
                  </p>
                </div>
                <div className="rounded-3xl bg-slate-950/65 p-5">
                  <p className="font-semibold text-white">
                    Tighten algorithm timing
                  </p>
                  <p className="mt-2 text-sm text-slate-400">
                    Focus on time complexity on the first pass of coding
                    problems.
                  </p>
                </div>
                <div className="rounded-3xl bg-slate-950/65 p-5">
                  <p className="font-semibold text-white">
                    Rehearse design tradeoffs
                  </p>
                  <p className="mt-2 text-sm text-slate-400">
                    Highlight scale, fault tolerance, and cost in every system
                    design answer.
                  </p>
                </div>
              </div>
            </motion.aside>
          </section>

          <section className="grid gap-6 xl:grid-cols-[1.5fr_0.95fr]">
            <div className="space-y-6">
              <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_40px_80px_rgba(0,0,0,0.28)]">
                <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
                  <div>
                    <p className="text-sm uppercase tracking-[0.22em] text-slate-400">
                      Performance charts
                    </p>
                    <h2 className="mt-2 text-2xl font-semibold text-white">
                      Weekly readiness trend
                    </h2>
                  </div>
                  <div className="flex items-center gap-3 rounded-full bg-slate-900/70 px-4 py-2 text-sm text-slate-300">
                    <span className="inline-flex h-2.5 w-2.5 rounded-full bg-gradient-to-r from-blue-400 via-sky-400 to-cyan-400" />
                    Study focus
                  </div>
                </div>
                <div className="mt-6 h-[320px] overflow-hidden rounded-[1.75rem] bg-gradient-to-br from-slate-950/95 to-slate-900/70 p-5">
                  <div className="relative h-full overflow-hidden rounded-[1.5rem] border border-white/10 bg-[#0f1220] p-5">
                    <div className="absolute -left-16 top-0 h-72 w-72 rounded-full bg-blue-500/10 blur-3xl" />
                    <div className="absolute right-4 top-16 h-24 w-24 rounded-full bg-sky-400/10 blur-3xl" />
                    <div className="relative z-10 flex h-full flex-col justify-between">
                      <div className="flex items-center justify-between text-slate-400">
                        <span>Mon</span>
                        <span>Wed</span>
                        <span>Fri</span>
                        <span>Sun</span>
                      </div>
                      <div className="flex h-full items-end justify-between gap-4">
                        {["14", "18", "17", "20"].map((value, idx) => (
                          <div key={idx} className="flex-1">
                            <div
                              className="mx-auto mb-2 h-[calc(18*2px)] w-full max-w-[56px] rounded-3xl bg-gradient-to-b from-slate-700 to-slate-900"
                              style={{ height: `${Number(value) * 6}px` }}
                            />
                            <p className="text-center text-xs text-slate-400">
                              {value}h
                            </p>
                          </div>
                        ))}
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_40px_80px_rgba(0,0,0,0.28)]">
                <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
                  <div>
                    <p className="text-sm uppercase tracking-[0.22em] text-slate-400">
                      Coding score analytics
                    </p>
                    <h2 className="mt-2 text-2xl font-semibold text-white">
                      Problem solving health
                    </h2>
                  </div>
                  <div className="rounded-full bg-slate-900/70 px-4 py-2 text-sm text-slate-300">
                    View by skill
                  </div>
                </div>
                <div className="mt-6 grid gap-4 sm:grid-cols-2">
                  <CircularProgress
                    label="Coding"
                    value={88}
                    accent="#60a5fa"
                  />
                  <CircularProgress
                    label="Communication"
                    value={82}
                    accent="#7dd3fc"
                  />
                </div>
              </div>
            </div>

            <div className="space-y-6">
              <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_40px_80px_rgba(0,0,0,0.28)]">
                <div className="flex items-center justify-between gap-3">
                  <div>
                    <p className="text-sm uppercase tracking-[0.22em] text-slate-400">
                      Daily streak
                    </p>
                    <h2 className="mt-2 text-2xl font-semibold text-white">
                      Consistency meter
                    </h2>
                  </div>
                  <span className="rounded-full bg-blue-500/15 px-3 py-2 text-sm text-slate-200">
                    6 days
                  </span>
                </div>
                <div className="mt-6 grid grid-cols-7 gap-3">
                  {dailyStreak.map((item) => (
                    <div
                      key={item.day}
                      className={`rounded-3xl border border-white/10 p-4 text-center transition ${item.active ? "bg-gradient-to-br from-blue-500/30 via-sky-400/20 to-indigo-500/20 text-white" : "bg-slate-950/60 text-slate-400"}`}
                    >
                      <p className="text-xs uppercase tracking-[0.22em]">
                        {item.day}
                      </p>
                    </div>
                  ))}
                </div>
              </div>

              <div className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_40px_80px_rgba(0,0,0,0.28)]">
                <div className="flex items-center justify-between gap-3">
                  <div>
                    <p className="text-sm uppercase tracking-[0.22em] text-slate-400">
                      Skill heatmap
                    </p>
                    <h2 className="mt-2 text-2xl font-semibold text-white">
                      Communication + coding
                    </h2>
                  </div>
                  <span className="text-sm text-slate-400">
                    Real-time forecast
                  </span>
                </div>
                <div className="mt-6 grid gap-3 sm:grid-cols-2">
                  {skillHeatmap.map((item) => (
                    <div
                      key={item.name}
                      className="glass rounded-3xl border border-white/10 p-4"
                    >
                      <div className="flex items-center justify-between gap-3">
                        <p className="font-semibold text-white">{item.name}</p>
                        <span className="text-sm text-slate-300">
                          {item.value}%
                        </span>
                      </div>
                      <div className="mt-4 h-3 overflow-hidden rounded-full bg-white/5">
                        <div
                          className="h-full rounded-full bg-gradient-to-r from-sky-400 via-blue-500 to-indigo-500"
                          style={{ width: `${item.value}%` }}
                        />
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            </div>
          </section>

          <section className="glass rounded-[2rem] border border-white/10 p-6 shadow-[0_40px_80px_rgba(0,0,0,0.28)]">
            <div className="flex flex-col gap-4 xl:flex-row xl:items-center xl:justify-between">
              <div>
                <p className="text-sm uppercase tracking-[0.22em] text-slate-400">
                  Interview history table
                </p>
                <h2 className="mt-2 text-2xl font-semibold text-white">
                  Recent mock interviews
                </h2>
              </div>
              <button className="inline-flex items-center gap-2 rounded-full bg-gradient-to-r from-blue-500 to-sky-400 px-5 py-3 text-sm font-semibold text-white shadow-[0_18px_50px_rgba(59,130,246,0.25)] transition hover:brightness-110">
                <span className="material-symbols-outlined">bar_chart</span>
                Export report
              </button>
            </div>

            <div className="mt-6 overflow-hidden rounded-[1.75rem] border border-white/10 bg-[#0e1120]/80">
              <table className="min-w-full border-collapse text-left text-sm text-slate-300">
                <thead className="bg-slate-950/90 text-slate-400">
                  <tr>
                    <th className="px-6 py-4">Company</th>
                    <th className="px-6 py-4">Role</th>
                    <th className="px-6 py-4">Score</th>
                    <th className="px-6 py-4">Date</th>
                    <th className="px-6 py-4">Outcome</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-white/5">
                  {history.map((row) => (
                    <tr
                      key={row.company}
                      className="transition hover:bg-slate-900/70"
                    >
                      <td className="px-6 py-5 font-medium text-white">
                        {row.company}
                      </td>
                      <td className="px-6 py-5">{row.role}</td>
                      <td className="px-6 py-5">{row.score}</td>
                      <td className="px-6 py-5">{row.date}</td>
                      <td className="px-6 py-5 text-slate-200">
                        {row.outcome}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </section>
        </main>
      </div>
    </div>
  );
}
