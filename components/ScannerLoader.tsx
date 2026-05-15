"use client";

import { motion } from "framer-motion";
import { FileSearch, ScanLine, Sparkles, Cpu, Brain } from "lucide-react";

export default function ScannerLoader() {
  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/95 backdrop-blur-xl">
      <div className="relative w-full max-w-4xl mx-auto p-8">
        {/* Animated Background Glow */}
        <motion.div
          className="absolute inset-0 bg-gradient-to-r from-blue-500/20 via-cyan-500/20 to-purple-500/20 rounded-full blur-3xl"
          animate={{
            scale: [1, 1.2, 1],
            opacity: [0.3, 0.6, 0.3],
          }}
          transition={{
            duration: 2,
            repeat: Infinity,
            ease: "easeInOut",
          }}
        />

        {/* Main Content */}
        <div className="relative bg-black/50 backdrop-blur-xl rounded-2xl border border-white/10 p-8 shadow-2xl">
          {/* Header */}
          <div className="text-center mb-8">
            <motion.div
              initial={{ scale: 0 }}
              animate={{ scale: 1 }}
              transition={{ type: "spring", delay: 0.2 }}
              className="inline-flex items-center justify-center p-4 rounded-full bg-gradient-to-br from-blue-500/20 to-cyan-500/20 mb-4"
            >
              <Brain className="w-12 h-12 text-blue-400" />
            </motion.div>
            <motion.h2
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="text-2xl font-bold text-white mb-2"
            >
              AI Analyzing Your Resume
            </motion.h2>
            <motion.p
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              transition={{ delay: 0.3 }}
              className="text-gray-400 text-sm"
            >
              Our AI is scanning and extracting information
            </motion.p>
          </div>

          {/* Scanner Animation */}
          <div className="relative mb-8">
            {/* Document Icon */}
            <motion.div
              animate={{ y: [0, -10, 0] }}
              transition={{ duration: 1.5, repeat: Infinity }}
              className="flex justify-center mb-4"
            >
              <FileSearch className="w-16 h-16 text-cyan-400" />
            </motion.div>

            {/* Scanning Line */}
            <div className="relative h-32 bg-gradient-to-r from-transparent via-blue-500/20 to-transparent rounded-lg overflow-hidden">
              <motion.div
                className="absolute inset-x-0 h-0.5 bg-gradient-to-r from-transparent via-cyan-400 to-transparent"
                animate={{
                  top: ["0%", "100%"],
                  opacity: [0, 1, 0],
                }}
                transition={{
                  duration: 1.5,
                  repeat: Infinity,
                  ease: "linear",
                }}
              />
              <ScanLine className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-32 h-32 text-cyan-400/30" />
            </div>

            {/* Progress Bar */}
            <div className="mt-6">
              <div className="h-1 bg-gray-800 rounded-full overflow-hidden">
                <motion.div
                  className="h-full bg-gradient-to-r from-blue-500 via-cyan-500 to-purple-500 rounded-full"
                  initial={{ width: "0%" }}
                  animate={{ width: "100%" }}
                  transition={{ duration: 3, ease: "easeInOut" }}
                />
              </div>
            </div>
          </div>

          {/* Scanning Steps */}
          <div className="space-y-3">
            {[
              {
                icon: Sparkles,
                text: "Extracting text from resume...",
                delay: 0.5,
              },
              {
                icon: Cpu,
                text: "Analyzing skills and experience...",
                delay: 1,
              },
              {
                icon: Brain,
                text: "Matching with profile fields...",
                delay: 1.5,
              },
              { icon: FileSearch, text: "Preparing your profile...", delay: 2 },
            ].map((step, index) => (
              <motion.div
                key={index}
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: step.delay }}
                className="flex items-center gap-3 text-sm text-gray-400"
              >
                <motion.div
                  animate={{ rotate: 360 }}
                  transition={{
                    duration: 1,
                    repeat: Infinity,
                    delay: step.delay,
                  }}
                >
                  <step.icon className="w-4 h-4 text-cyan-400" />
                </motion.div>
                <span>{step.text}</span>
                <motion.div
                  initial={{ scale: 0 }}
                  animate={{ scale: 1 }}
                  transition={{ delay: step.delay + 0.5 }}
                  className="ml-auto"
                >
                  <div className="w-2 h-2 bg-green-500 rounded-full" />
                </motion.div>
              </motion.div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
