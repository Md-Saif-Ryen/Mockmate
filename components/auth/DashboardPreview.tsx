"use client";

import React from "react";
import { motion } from "framer-motion";

const DashboardPreview: React.FC = () => {
  const containerVariants = {
    hidden: { opacity: 0, y: 20 },
    visible: {
      opacity: 1,
      y: 0,
      transition: {
        duration: 0.6,
        ease: "easeOut",
      },
    },
  };

  const itemVariants = {
    hidden: { opacity: 0 },
    visible: {
      opacity: 1,
      transition: { duration: 0.4 },
    },
  };

  return (
    <motion.div
      className="relative"
      variants={containerVariants}
      initial="hidden"
      animate="visible"
    >
      {/* Glow Background */}
      <div className="absolute inset-0 bg-gradient-to-r from-blue-600 to-cyan-600 rounded-xl opacity-15 blur-xl" />

      {/* Card Content */}
      <div className="relative bg-gradient-to-br from-slate-900/80 to-slate-800/60 rounded-xl p-6 border border-slate-700/40 backdrop-blur-md">
        {/* Header */}
        <motion.div className="space-y-3 mb-4" variants={itemVariants}>
          <div className="h-3 w-24 bg-gradient-to-r from-blue-500 to-cyan-400 rounded-full" />
          <div className="space-y-2">
            <div className="h-2 bg-slate-700/60 rounded w-full" />
            <div className="h-2 bg-slate-700/60 rounded w-2/3" />
          </div>
        </motion.div>

        {/* Stats Grid */}
        <motion.div className="grid grid-cols-2 gap-3" variants={itemVariants}>
          <div className="h-12 bg-slate-700/40 rounded-lg border border-blue-500/20 hover:border-blue-500/40 transition-colors" />
          <div className="h-12 bg-slate-700/40 rounded-lg border border-blue-500/20 hover:border-blue-500/40 transition-colors" />
          <div className="h-12 bg-slate-700/40 rounded-lg border border-blue-500/20 hover:border-blue-500/40 transition-colors" />
          <div className="h-12 bg-slate-700/40 rounded-lg border border-blue-500/20 hover:border-blue-500/40 transition-colors" />
        </motion.div>
      </div>
    </motion.div>
  );
};

export default DashboardPreview;
