"use client";

import React, { ReactNode } from "react";
import { motion } from "framer-motion";

interface AuthCardProps {
  children: ReactNode;
  className?: string;
}

const AuthCard: React.FC<AuthCardProps> = ({ children, className = "" }) => {
  const containerVariants = {
    hidden: { opacity: 0 },
    visible: {
      opacity: 1,
      transition: {
        staggerChildren: 0.1,
        delayChildren: 0.2,
      },
    },
  };

  const cardVariants = {
    hidden: { opacity: 0, scale: 0.95, y: 20 },
    visible: {
      opacity: 1,
      scale: 1,
      y: 0,
      transition: {
        duration: 0.6,
        ease: [0.34, 1.56, 0.64, 1],
      },
    },
  };

  const glowVariants = {
    animate: {
      boxShadow: [
        "0 0 20px rgba(37, 99, 235, 0.2)",
        "0 0 40px rgba(56, 189, 248, 0.4)",
        "0 0 20px rgba(37, 99, 235, 0.2)",
      ],
      transition: {
        duration: 3,
        repeat: Infinity,
        ease: "easeInOut",
      },
    },
  };

  return (
    <motion.div
      className="w-full max-w-md"
      variants={containerVariants}
      initial="hidden"
      animate="visible"
    >
      {/* Glow Background */}
      <motion.div
        className="absolute inset-0 bg-gradient-to-br from-blue-600/10 to-cyan-600/10 rounded-2xl blur-2xl -z-10"
        variants={glowVariants}
        animate="animate"
      />

      {/* Main Card */}
      <motion.div
        className={`
          relative rounded-2xl p-8 md:p-10
          bg-slate-950/40 backdrop-blur-xl
          border border-slate-700/40 border-opacity-50
          shadow-2xl
          ${className}
        `}
        variants={cardVariants}
        initial="hidden"
        animate="visible"
      >
        {/* Decorative Top Border */}
        <div className="absolute top-0 left-0 right-0 h-px bg-gradient-to-r from-transparent via-blue-500/40 to-transparent" />

        {children}
      </motion.div>
    </motion.div>
  );
};

export default AuthCard;
