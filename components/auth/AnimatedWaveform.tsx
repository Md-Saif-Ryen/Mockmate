"use client";

import React from "react";
import { motion } from "framer-motion";

const AnimatedWaveform: React.FC = () => {
  const bars = Array.from({ length: 12 }, (_, i) => i);

  return (
    <div className="flex items-center justify-center gap-1 h-12">
      {bars.map((bar) => (
        <motion.div
          key={bar}
          className="w-1 bg-gradient-to-t from-blue-400 to-cyan-300 rounded-full"
          animate={{
            height: [8, 24, 16, 20, 12, 28, 16, 20, 12, 24, 16, 20],
          }}
          transition={{
            duration: 1.5,
            repeat: Infinity,
            ease: "easeInOut",
            delay: bar * 0.08,
          }}
        />
      ))}
    </div>
  );
};

export default AnimatedWaveform;
