// components/Hero.tsx
"use client";

import { motion, useScroll, useTransform } from "framer-motion";
import { useRef, useState, useEffect } from "react";
import Image from "next/image";
import VoiceWave from "./VoiceWave";

export default function Hero() {
  const containerRef = useRef<HTMLDivElement>(null);
  const [isMobile, setIsMobile] = useState(false);
  const { scrollYProgress } = useScroll({
    target: containerRef,
    offset: ["start start", "end start"],
  });

  const y = useTransform(scrollYProgress, [0, 1], [0, 200]);
  const opacity = useTransform(scrollYProgress, [0, 0.5, 1], [1, 0.5, 0]);

  useEffect(() => {
    const checkMobile = () => {
      setIsMobile(window.innerWidth < 768);
    };
    checkMobile();
    window.addEventListener("resize", checkMobile);
    return () => window.removeEventListener("resize", checkMobile);
  }, []);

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

  const itemVariants = {
    hidden: { opacity: 0, y: 20 },
    visible: {
      opacity: 1,
      y: 0,
      transition: { duration: 0.6, ease: "easeOut" },
    },
  };

  const imageVariants = {
    hidden: { opacity: 0, scale: 0.9, rotateX: -15 },
    visible: {
      opacity: 1,
      scale: 1,
      rotateX: 0,
      transition: {
        duration: 0.8,
        delay: 0.3,
        ease: "backOut",
      },
    },
  };

  return (
    <section
      ref={containerRef}
      className="relative min-h-screen flex items-center overflow-hidden px-4 md:px-6 lg:px-8 pt-20 md:pt-24"
    >
      {/* Background Gradient */}
      <div className="absolute inset-0 glow-accent -z-10" />

      {/* Parallax Background Elements */}
      <motion.div
        style={{ y, opacity }}
        className="absolute inset-0 -z-5 pointer-events-none"
      >
        <div className="absolute top-20 left-10 w-72 h-72 bg-primary/5 rounded-full blur-3xl" />
        <div className="absolute bottom-20 right-10 w-96 h-96 bg-secondary/5 rounded-full blur-3xl" />
      </motion.div>

      <div className="max-w-7xl mx-auto w-full">
        <motion.div
          variants={containerVariants}
          initial="hidden"
          animate="visible"
          className="grid lg:grid-cols-2 gap-8 md:gap-12 lg:gap-16 items-center"
        >
          {/* Left Content */}
          <div className="space-y-6 md:space-y-8 text-center lg:text-left">
            <motion.div
              variants={itemVariants}
              className="inline-flex items-center justify-center lg:justify-start px-4 py-2 rounded-full glass text-secondary text-xs md:text-sm font-semibold tracking-wider mx-auto lg:mx-0"
            >
              <span className="material-symbols-outlined text-sm md:text-base mr-2">
                auto_awesome
              </span>
              AI-POWERED PREPARATION
            </motion.div>

            <motion.h1
              variants={itemVariants}
              className="text-4xl sm:text-5xl md:text-6xl lg:text-7xl font-extrabold leading-tight"
            >
              Master Your Next <br className="hidden sm:block" />
              <span className="text-gradient">Interview with AI</span>
            </motion.h1>

            <motion.p
              variants={itemVariants}
              className="text-base md:text-lg text-on-surface-variant max-w-5xl mx-auto lg:mx-0"
            >
              Simulate real-world engineering interviews with our intelligent
              agent. Get instant feedback, body language analysis, and
              personalized coaching.
            </motion.p>

            <motion.div
              variants={itemVariants}
              className="flex flex-col sm:flex-row gap-4 justify-center lg:justify-start pt-4"
            >
              <motion.button
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
                className="bg-primary text-on-primary px-6 md:px-8 py-3 md:py-4 rounded-xl font-bold flex items-center justify-center gap-2 hover:shadow-[0_0_20px_rgba(180,197,255,0.3)] transition-all duration-300"
              >
                Start Free Trial
                <span className="material-symbols-outlined text-lg md:text-xl">
                  arrow_forward
                </span>
              </motion.button>
              <motion.button
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
                className="glass px-6 md:px-8 py-3 md:py-4 rounded-xl font-bold flex items-center justify-center gap-2 hover:bg-white/10 transition-all duration-300"
              >
                Watch Demo
              </motion.button>
            </motion.div>
          </div>

          {/* Right Card - Fixed Image Issue */}
          <motion.div
            variants={imageVariants}
            className="relative glass rounded-2xl p-4 md:p-6 border-white/20 aspect-video flex flex-col justify-between overflow-hidden group"
          >
            {/* Background Image Container - Fixed */}
            <div className="absolute inset-0 overflow-hidden rounded-xl">
              <Image
                alt="Abstract AI Interface"
                src="https://lh3.googleusercontent.com/aida-public/AB6AXuAgK7uhBUxSbeZ4B_vtP1yRzJeH91XOCM9Nbu9v4xwaNGm_0io2lGRkWWotElGPuvvenQ9mENHlnn4Ug5rClFJdsLw22ikqN4CCea0-d_wC0d-2Tq8XiZthKelG-fOaDdEAri41wmeigWVDQwdrW17rfbhGjvJ7ONI8Ge7OX_O19ziAnionv3VgkOUkAwY2aJ3ufThbrAo5_0WiABR_pSLl-ZMskGHxMUT60LkKXCLArkePyKchg8jrtlxc6Zd37EP_Y-V3M4yYYdmL"
                fill
                className="object-cover grayscale group-hover:grayscale-0 transition-all duration-1000"
                sizes="(max-width: 768px) 100vw, 50vw"
                priority
                unoptimized // External image ke liye add kiya (optional)
              />
            </div>

            {/* Header */}
            <div className="relative z-10 flex justify-between items-start">
              <div className="flex items-center gap-3 md:gap-4">
                <div className="w-10 h-10 md:w-12 md:h-12 rounded-full bg-secondary-container flex items-center justify-center backdrop-blur-sm">
                  <span className="material-symbols-outlined text-on-secondary-container text-lg md:text-xl">
                    psychology
                  </span>
                </div>
                <div>
                  <h3 className="font-bold text-sm md:text-base">
                    Interviewer AI
                  </h3>
                  <p className="text-xs text-secondary">
                    Active • Processing...
                  </p>
                </div>
              </div>
              <div className="px-3 py-1 md:px-4 md:py-2 glass rounded-lg text-[10px] md:text-xs font-bold uppercase tracking-widest text-primary backdrop-blur-sm">
                Live Session
              </div>
            </div>

            {/* Voice Wave & Text */}
            <div className="relative z-10 flex flex-col items-center gap-4 md:gap-6">
              <VoiceWave isActive={true} />
              <p className="text-center text-sm md:text-base lg:text-lg font-semibold text-white px-2 backdrop-blur-sm">
                {isMobile
                  ? '"Could you explain your approach to handling distributed state?"'
                  : '"Could you explain your approach to handling distributed state in microservices?"'}
              </p>
            </div>

            {/* Progress Bar */}
            <div className="relative z-10 w-full h-1 bg-white/10 rounded-full overflow-hidden">
              <motion.div
                initial={{ width: "0%" }}
                animate={{ width: "66.6%" }}
                transition={{ duration: 1.5, delay: 0.5, ease: "easeOut" }}
                className="h-full bg-primary shadow-[0_0_10px_#b4c5ff] rounded-full"
              />
            </div>

            {/* Floating Animation Overlay */}
            <motion.div
              animate={{
                scale: [1, 1.05, 1],
                opacity: [0, 0.5, 0],
              }}
              transition={{
                duration: 3,
                repeat: Infinity,
                ease: "easeInOut",
              }}
              className="absolute inset-0 pointer-events-none rounded-2xl bg-gradient-to-r from-primary/0 via-primary/10 to-primary/0"
            />
          </motion.div>
        </motion.div>
      </div>
    </section>
  );
}
