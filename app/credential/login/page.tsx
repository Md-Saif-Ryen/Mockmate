"use client";

import React, { useState, useCallback, useEffect } from "react";
import { motion, useScroll, useTransform, Variants } from "framer-motion";
import {
  Eye,
  EyeOff,
  Mail,
  Lock,
  ArrowRight,
  Loader2,
  Shield,
  Users,
  TrendingUp,
  Sparkles,
  CheckCircle,
  AlertCircle,
  CheckCircle2,
  X,
} from "lucide-react";
import { Github, Facebook, Google } from "@thesvg/react";
import Link from "next/link";
import { signIn, useSession } from "next-auth/react";
import { useRouter } from "next/navigation";

// ==================== CUSTOM TOAST COMPONENT ====================
interface ToastProps {
  message: string;
  type: "success" | "error" | "info";
  onClose: () => void;
}

const Toast: React.FC<ToastProps> = ({ message, type, onClose }) => {
  useEffect(() => {
    const timer = setTimeout(() => {
      onClose();
    }, 5000);
    return () => clearTimeout(timer);
  }, [onClose]);

  const icons = {
    success: <CheckCircle2 className="w-5 h-5 text-green-400" />,
    error: <AlertCircle className="w-5 h-5 text-red-400" />,
    info: <Shield className="w-5 h-5 text-blue-400" />,
  };

  const bgColors = {
    success:
      "bg-gradient-to-r from-green-500/10 to-emerald-500/10 border-green-500/30",
    error: "bg-gradient-to-r from-red-500/10 to-rose-500/10 border-red-500/30",
    info: "bg-gradient-to-r from-blue-500/10 to-cyan-500/10 border-blue-500/30",
  };

  return (
    <motion.div
      initial={{ opacity: 0, x: 50 }}
      animate={{ opacity: 1, x: 0 }}
      exit={{ opacity: 0, x: 50 }}
      className={`fixed top-20 right-4 z-50 flex items-center gap-3 px-4 py-3 rounded-xl backdrop-blur-xl border ${bgColors[type]} shadow-2xl`}
    >
      {icons[type]}
      <p className="text-sm text-white">{message}</p>
      <button
        onClick={onClose}
        className="ml-2 text-slate-400 hover:text-white transition-colors"
      >
        <X className="w-4 h-4" />
      </button>
    </motion.div>
  );
};

// ==================== CUSTOM LOADER COMPONENT ====================
const CustomLoader: React.FC<{ size?: "sm" | "md" | "lg"; text?: string }> = ({
  size = "md",
  text = "Loading...",
}) => {
  const sizes = {
    sm: "w-5 h-5",
    md: "w-8 h-8",
    lg: "w-12 h-12",
  };

  return (
    <div className="flex flex-col items-center justify-center gap-3">
      <div className="relative">
        <div
          className={`${sizes[size]} border-2 border-blue-500/20 rounded-full animate-spin border-t-blue-500`}
        />
        <div
          className={`${sizes[size]} absolute inset-0 border-2 border-cyan-500/20 rounded-full animate-ping opacity-75`}
        />
      </div>
      {text && (
        <motion.p
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          className="text-sm text-slate-400 font-medium"
        >
          {text}
        </motion.p>
      )}
    </div>
  );
};

// ==================== INPUT COMPONENT ====================
const Input: React.FC<{
  label: string;
  name: string;
  type: string;
  icon: any;
  placeholder: string;
  value: string;
  onChange: (e: React.ChangeEvent<HTMLInputElement>) => void;
  error?: string;
  autoComplete?: string;
  disabled?: boolean;
}> = ({
  label,
  name,
  type,
  icon: Icon,
  placeholder,
  value,
  onChange,
  error,
  autoComplete,
  disabled,
}) => (
  <motion.div
    className="space-y-2"
    initial={{ opacity: 0, y: 10 }}
    animate={{ opacity: 1, y: 0 }}
    transition={{ duration: 0.4 }}
  >
    <label className="block text-sm font-medium text-slate-200">{label}</label>
    <div className="relative group">
      <Icon className="absolute left-3.5 top-1/2 -translate-y-1/2 w-5 h-5 text-blue-400/60 group-focus-within:text-blue-400 transition-colors duration-300 pointer-events-none" />
      <input
        name={name}
        type={type}
        placeholder={placeholder}
        value={value}
        onChange={onChange}
        disabled={disabled}
        autoComplete={autoComplete}
        className={`
          w-full px-4 py-3 pl-11 rounded-xl text-white
          bg-slate-900/50 border border-slate-700/50
          placeholder-slate-500 placeholder-opacity-60
          focus:outline-none focus:border-blue-500/70 focus:bg-slate-900/80
          focus:shadow-lg focus:shadow-blue-500/20
          transition-all duration-300
          ${error ? "border-red-500/50 focus:border-red-500/70" : ""}
          ${disabled ? "opacity-50 cursor-not-allowed" : ""}
        `}
      />
    </div>
    {error && (
      <motion.p
        initial={{ opacity: 0, y: -10 }}
        animate={{ opacity: 1, y: 0 }}
        className="text-xs text-red-400"
      >
        {error}
      </motion.p>
    )}
  </motion.div>
);

// ==================== AUTH CARD COMPONENT ====================
const AuthCard: React.FC<{ children: React.ReactNode; className?: string }> = ({
  children,
  className,
}) => (
  <motion.div
    initial={{ opacity: 0, y: 20 }}
    animate={{ opacity: 1, y: 0 }}
    transition={{ duration: 0.5 }}
    className={`relative backdrop-blur-xl bg-white/5 rounded-2xl border border-white/10 shadow-2xl ${className}`}
  >
    <div className="absolute inset-0 bg-gradient-to-br from-blue-500/5 to-cyan-500/5 rounded-2xl" />
    <div className="relative p-6 sm:p-8 md:p-10">{children}</div>
  </motion.div>
);

// ==================== GRADIENT ORBS ====================
const GradientOrbs: React.FC = () => {
  const { scrollY } = useScroll();
  const y1 = useTransform(scrollY, [0, 500], [0, 100]);
  const y2 = useTransform(scrollY, [0, 500], [0, -50]);

  return (
    <div className="fixed inset-0 overflow-hidden pointer-events-none">
      <motion.div
        style={{ y: y1 }}
        className="absolute top-20 -left-40 w-80 h-80 bg-blue-600 rounded-full mix-blend-multiply filter blur-3xl opacity-20 animate-pulse"
      />
      <motion.div
        style={{ y: y2 }}
        className="absolute top-40 -right-40 w-80 h-80 bg-cyan-600 rounded-full mix-blend-multiply filter blur-3xl opacity-20 animate-pulse animation-delay-2000"
      />
      <div className="absolute -bottom-40 left-1/2 w-80 h-80 bg-indigo-600 rounded-full mix-blend-multiply filter blur-3xl opacity-20 animate-pulse animation-delay-4000" />
    </div>
  );
};

// ==================== FLOATING PARTICLES ====================
const FloatingParticles: React.FC = () => {
  const particles = Array.from({ length: 50 }, (_, i) => ({
    id: i,
    left: Math.random() * 100,
    delay: Math.random() * 5,
    duration: 10 + Math.random() * 20,
    size: 2 + Math.random() * 4,
  }));

  return (
    <div className="fixed inset-0 overflow-hidden pointer-events-none">
      {particles.map((particle) => (
        <motion.div
          key={particle.id}
          className="absolute bg-blue-400/20 rounded-full"
          style={{
            left: `${particle.left}%`,
            width: particle.size,
            height: particle.size,
          }}
          animate={{
            y: ["100vh", "-100vh"],
            opacity: [0, 1, 0],
          }}
          transition={{
            duration: particle.duration,
            repeat: Infinity,
            delay: particle.delay,
            ease: "linear",
          }}
        />
      ))}
    </div>
  );
};

// ==================== DASHBOARD PREVIEW ====================
const DashboardPreview: React.FC = () => {
  const stats = [
    { label: "Questions Answered", value: "1,234", change: "+12%" },
    { label: "Success Rate", value: "94%", change: "+5%" },
    { label: "Avg. Response", value: "2.3s", change: "-0.5s" },
  ];

  return (
    <motion.div
      className="bg-gradient-to-br from-slate-900/80 to-slate-800/80 backdrop-blur-sm rounded-2xl border border-white/10 p-6 shadow-xl"
      whileHover={{ scale: 1.02 }}
      transition={{ duration: 0.3 }}
    >
      <div className="flex items-center justify-between mb-4">
        <div className="flex items-center gap-2">
          <div className="w-3 h-3 bg-green-500 rounded-full animate-pulse" />
          <span className="text-xs text-green-400 font-mono">Live Session</span>
        </div>
        <Sparkles className="w-4 h-4 text-yellow-400" />
      </div>

      <div className="space-y-3">
        {stats.map((stat, idx) => (
          <motion.div
            key={idx}
            className="flex justify-between items-center"
            initial={{ opacity: 0, x: -20 }}
            animate={{ opacity: 1, x: 0 }}
            transition={{ delay: idx * 0.1 }}
          >
            <span className="text-slate-400 text-sm">{stat.label}</span>
            <div className="flex items-center gap-2">
              <span className="text-white font-semibold">{stat.value}</span>
              <span className="text-xs text-green-400">{stat.change}</span>
            </div>
          </motion.div>
        ))}
      </div>

      <motion.div
        className="mt-4 pt-3 border-t border-white/10"
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.3 }}
      >
        <div className="flex items-center justify-between text-xs">
          <span className="text-slate-400">AI Confidence</span>
          <div className="flex items-center gap-2">
            <div className="w-24 h-1.5 bg-slate-700 rounded-full overflow-hidden">
              <motion.div
                className="h-full bg-gradient-to-r from-blue-500 to-cyan-500 rounded-full"
                initial={{ width: 0 }}
                animate={{ width: "87%" }}
                transition={{ duration: 1, delay: 0.5 }}
              />
            </div>
            <span className="text-blue-400 font-mono">87%</span>
          </div>
        </div>
      </motion.div>
    </motion.div>
  );
};

// ==================== ANIMATED WAVEFORM ====================
const AnimatedWaveform: React.FC = () => {
  const bars = Array.from({ length: 20 }, (_, i) => ({
    height: 20 + Math.random() * 40,
    delay: i * 0.05,
  }));

  return (
    <div className="flex items-center justify-center gap-1 h-16">
      {bars.map((bar, idx) => (
        <motion.div
          key={idx}
          className="w-1.5 bg-gradient-to-t from-blue-500 to-cyan-500 rounded-full"
          initial={{ height: 10 }}
          animate={{ height: [10, bar.height, 10] }}
          transition={{
            duration: 1,
            repeat: Infinity,
            delay: bar.delay,
            ease: "easeInOut",
          }}
        />
      ))}
    </div>
  );
};

// ==================== FORM STATE INTERFACES ====================
interface FormState {
  email: string;
  password: string;
  rememberMe: boolean;
}

interface FormErrors {
  email?: string;
  password?: string;
}

// ==================== MAIN LOGIN PAGE ====================
const LoginPage: React.FC = () => {
  const router = useRouter();
  const { data: session, status } = useSession();

  const [formState, setFormState] = useState<FormState>({
    email: "",
    password: "",
    rememberMe: false,
  });

  const [errors, setErrors] = useState<FormErrors>({});
  const [isLoading, setIsLoading] = useState(false);
  const [showPassword, setShowPassword] = useState(false);
  const [toast, setToast] = useState<{
    message: string;
    type: "success" | "error" | "info";
  } | null>(null);
  const [activeProvider, setActiveProvider] = useState<string | null>(null);

  // Redirect if already logged in
  useEffect(() => {
    if (status === "authenticated" && session) {
      router.push("/dashboard");
    }
  }, [status, session, router]);

  // Show toast helper
  const showToast = (message: string, type: "success" | "error" | "info") => {
    setToast({ message, type });
  };

  // Email validation only
  const validateEmail = (email: string): boolean => {
    const emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    return emailRegex.test(email);
  };

  const validateForm = useCallback((): boolean => {
    const newErrors: FormErrors = {};

    // Only validate email
    if (!formState.email) {
      newErrors.email = "Email is required";
    } else if (!validateEmail(formState.email)) {
      newErrors.email = "Please enter a valid email address";
    }

    // Only check if password is provided (no strength validation)
    if (!formState.password) {
      newErrors.password = "Password is required";
    }

    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  }, [formState]);

  const handleInputChange = useCallback(
    (e: React.ChangeEvent<HTMLInputElement>) => {
      const { name, value, type, checked } = e.target;
      setFormState((prev) => ({
        ...prev,
        [name]: type === "checkbox" ? checked : value,
      }));
      if (errors[name as keyof FormErrors]) {
        setErrors((prev) => ({
          ...prev,
          [name]: undefined,
        }));
      }
    },
    [errors],
  );

  // Email/password login
  const handleLogin = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();

    if (!validateForm()) {
      showToast("Please fill in all required fields", "error");
      return;
    }

    setIsLoading(true);
    setActiveProvider("credentials");

    try {
      const result = await signIn("credentials", {
        email: formState.email,
        password: formState.password,
        rememberMe: formState.rememberMe,
        redirect: false,
      });

      if (result?.error) {
        showToast(
          result.error || "Login failed. Please check your credentials.",
          "error",
        );
        setActiveProvider(null);
      } else if (result?.ok) {
        showToast("Login successful! Redirecting...", "success");
        setTimeout(() => {
          router.push("/dashboard");
        }, 1500);
      }
    } catch (error) {
      console.error("Login error:", error);
      showToast("An unexpected error occurred. Please try again.", "error");
      setActiveProvider(null);
    } finally {
      setIsLoading(false);
    }
  };

  // Social login handlers with mutual exclusion
  const handleSocialLogin = useCallback(
    async (provider: "google" | "github" | "facebook") => {
      if (activeProvider) {
        showToast(`Already logging in with ${activeProvider}`, "info");
        return;
      }

      setActiveProvider(provider);

      try {
        const result = await signIn(provider, {
          redirect: false,
          callbackUrl: "/dashboard",
        });

        if (result?.error) {
          showToast(
            `${provider.charAt(0).toUpperCase() + provider.slice(1)} login failed. Please try again.`,
            "error",
          );
          setActiveProvider(null);
        } else if (result?.ok) {
          showToast(
            `${provider.charAt(0).toUpperCase() + provider.slice(1)} login successful!`,
            "success",
          );
          setTimeout(() => {
            router.push("/dashboard");
          }, 1500);
        }
      } catch (error) {
        console.error(`${provider} login error:`, error);
        showToast(
          `Unable to connect with ${provider}. Please try again later.`,
          "error",
        );
        setActiveProvider(null);
      }
    },
    [router, activeProvider],
  );

  const isAnyLoginInProgress = isLoading || activeProvider !== null;
  const isProviderLoading = (provider: string) => activeProvider === provider;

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

  const itemVariants: Variants = {
    hidden: { opacity: 0, y: 20 },
    visible: {
      opacity: 1,
      y: 0,
      transition: { duration: 0.6, ease: "easeOut" },
    },
  };

  // Show loading while checking session
  if (status === "loading") {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-[#020617] via-[#0a0f2a] to-[#020617]">
        <CustomLoader size="lg" text="Checking session..." />
      </div>
    );
  }

  return (
    <div className="relative pt-20 min-h-screen bg-gradient-to-br from-[#020617] via-[#0a0f2a] to-[#020617] overflow-x-hidden">
      <GradientOrbs />
      <FloatingParticles />

      {/* Toast Notification */}
      {toast && (
        <Toast
          message={toast.message}
          type={toast.type}
          onClose={() => setToast(null)}
        />
      )}

      {/* Demo Credentials Hint */}
      <div className="relative z-10 max-w-7xl mx-auto px-4 pt-4">
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="bg-blue-500/10 border border-blue-500/20 rounded-lg p-3 text-center"
        >
          <p className="text-sm text-blue-300">
            📝 Demo Credentials:{" "}
            <span className="font-mono">demo@mockmate.com</span> /{" "}
            <span className="font-mono">Demo@123</span>
          </p>
        </motion.div>
      </div>

      <div className="relative z-10 min-h-screen flex flex-col lg:flex-row">
        {/* Left Section - Hidden on mobile */}
        <motion.div
          className="hidden lg:flex lg:w-1/2 flex-col justify-between p-8 xl:p-12 overflow-y-auto"
          initial={{ opacity: 0, x: -50 }}
          animate={{ opacity: 1, x: 0 }}
          transition={{ duration: 0.8 }}
        >
          <motion.div
            variants={itemVariants}
            initial="hidden"
            animate="visible"
          >
            <motion.h2
              className="text-3xl xl:text-4xl font-bold bg-gradient-to-r from-blue-400 via-cyan-300 to-blue-400 bg-clip-text text-transparent"
              whileHover={{ scale: 1.05 }}
            >
              MockMate
            </motion.h2>
            <p className="text-slate-400 text-xs xl:text-sm mt-2 font-medium">
              AI Interview Mastery Platform
            </p>
          </motion.div>

          <motion.div
            className="space-y-6 xl:space-y-8 flex-1 flex flex-col justify-center py-8"
            variants={containerVariants}
            initial="hidden"
            animate="visible"
          >
            <motion.div variants={itemVariants}>
              <DashboardPreview />
            </motion.div>

            <motion.div
              className="space-y-3 xl:space-y-4"
              variants={itemVariants}
            >
              <h1 className="text-4xl xl:text-6xl font-bold text-white leading-tight tracking-tight">
                Ace Your Interviews
                <span className="block bg-gradient-to-r from-blue-400 via-cyan-300 to-blue-400 bg-clip-text text-transparent">
                  with AI
                </span>
              </h1>
              <p className="text-slate-400 text-base xl:text-lg leading-relaxed">
                Practice real-world interview scenarios powered by advanced AI.
                Get instant feedback and improve your performance.
              </p>
            </motion.div>

            <motion.div variants={itemVariants}>
              <AnimatedWaveform />
            </motion.div>

            <motion.div
              className="flex flex-wrap gap-6 xl:gap-8 pt-4"
              variants={containerVariants}
            >
              {[
                {
                  label: "Active Users",
                  value: "50K+",
                  icon: Users,
                  color: "text-blue-400",
                },
                {
                  label: "Success Rate",
                  value: "95%",
                  icon: TrendingUp,
                  color: "text-cyan-400",
                },
                {
                  label: "Interview Types",
                  value: "100+",
                  icon: CheckCircle,
                  color: "text-blue-400",
                },
              ].map((stat, index) => (
                <motion.div
                  key={index}
                  variants={itemVariants}
                  className="flex items-center gap-3"
                >
                  <stat.icon className={`w-6 h-6 ${stat.color}`} />
                  <div>
                    <div
                      className={`text-xl xl:text-2xl font-bold ${stat.color}`}
                    >
                      {stat.value}
                    </div>
                    <div className="text-xs text-slate-400">{stat.label}</div>
                  </div>
                </motion.div>
              ))}
            </motion.div>
          </motion.div>

          <motion.p className="text-slate-500 text-xs" variants={itemVariants}>
            Trusted by leading tech companies worldwide
          </motion.p>
        </motion.div>

        {/* Right Section - Login Form */}
        <div className="w-full lg:w-1/2 flex flex-col justify-center items-center px-4 sm:px-6 md:px-8 py-8 sm:py-12 md:py-16 lg:py-8">
          <AuthCard className="w-full mx-auto">
            {/* Mobile Logo */}
            <motion.div
              className="lg:hidden text-center mb-6"
              initial={{ opacity: 0, y: -20 }}
              animate={{ opacity: 1, y: 0 }}
            >
              <h2 className="text-2xl font-bold bg-gradient-to-r from-blue-400 via-cyan-300 to-blue-400 bg-clip-text text-transparent">
                MockMate
              </h2>
              <p className="text-slate-400 text-xs mt-1">
                AI Interview Mastery Platform
              </p>
            </motion.div>

            {/* Card Header */}
            <motion.div
              className="mb-6 sm:mb-8 text-center space-y-2"
              variants={containerVariants}
              initial="hidden"
              animate="visible"
            >
              <motion.h2
                className="text-2xl sm:text-3xl font-bold text-white"
                variants={itemVariants}
              >
                Welcome Back
              </motion.h2>
              <motion.p
                className="text-slate-400 text-sm sm:text-base"
                variants={itemVariants}
              >
                Sign in to continue your journey
              </motion.p>
            </motion.div>

            {/* Login Form */}
            <form onSubmit={handleLogin} className="space-y-4 sm:space-y-5">
              <Input
                label="Email Address"
                name="email"
                type="email"
                icon={Mail}
                placeholder="you@example.com"
                value={formState.email}
                onChange={handleInputChange}
                error={errors.email}
                autoComplete="email"
                disabled={isAnyLoginInProgress}
              />

              <motion.div
                className="space-y-2"
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.4, delay: 0.05 }}
              >
                <div className="flex justify-between items-center">
                  <label className="block text-sm font-medium text-slate-200">
                    Password
                  </label>
                  <Link
                    href="/credential/forgot-password"
                    className="text-xs text-blue-400 hover:text-blue-300 transition-colors font-medium"
                  >
                    Forgot password?
                  </Link>
                </div>
                <div className="relative group">
                  <Lock className="absolute left-3.5 top-1/2 -translate-y-1/2 w-5 h-5 text-blue-400/60 group-focus-within:text-blue-400 transition-colors pointer-events-none" />
                  <input
                    name="password"
                    type={showPassword ? "text" : "password"}
                    placeholder="••••••••"
                    value={formState.password}
                    onChange={handleInputChange}
                    disabled={isAnyLoginInProgress}
                    className={`
                      w-full px-4 py-3 pl-11 rounded-xl text-white
                      bg-slate-900/50 border border-slate-700/50
                      placeholder-slate-500 placeholder-opacity-60
                      focus:outline-none focus:border-blue-500/70 focus:bg-slate-900/80
                      focus:shadow-lg focus:shadow-blue-500/20
                      transition-all duration-300
                      ${errors.password ? "border-red-500/50" : ""}
                      ${isAnyLoginInProgress ? "opacity-50 cursor-not-allowed" : ""}
                    `}
                    autoComplete="current-password"
                  />
                  <button
                    type="button"
                    onClick={() => setShowPassword(!showPassword)}
                    className="absolute right-3.5 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-300 transition-colors"
                    disabled={isAnyLoginInProgress}
                  >
                    {showPassword ? (
                      <EyeOff className="w-5 h-5" />
                    ) : (
                      <Eye className="w-5 h-5" />
                    )}
                  </button>
                </div>
                {errors.password && (
                  <p className="text-xs text-red-400">{errors.password}</p>
                )}
              </motion.div>

              <motion.div
                className="flex items-center space-x-2.5"
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.4, delay: 0.1 }}
              >
                <input
                  type="checkbox"
                  id="rememberMe"
                  name="rememberMe"
                  checked={formState.rememberMe}
                  onChange={handleInputChange}
                  className="w-4 h-4 rounded border-slate-600 bg-slate-900/50 text-blue-500 focus:ring-blue-500/50 cursor-pointer"
                  disabled={isAnyLoginInProgress}
                />
                <label
                  htmlFor="rememberMe"
                  className="text-sm text-slate-400 cursor-pointer select-none"
                >
                  Keep me signed in
                </label>
              </motion.div>

              <motion.button
                type="submit"
                disabled={isAnyLoginInProgress}
                className="w-full bg-gradient-to-r from-blue-600 to-cyan-600 hover:from-blue-500 hover:to-cyan-500 disabled:from-slate-600 disabled:to-slate-600 text-white font-semibold py-3 rounded-xl mt-6 transition-all duration-300 disabled:cursor-not-allowed group relative overflow-hidden"
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.4, delay: 0.15 }}
                whileHover={{ scale: isAnyLoginInProgress ? 1 : 1.02 }}
                whileTap={{ scale: isAnyLoginInProgress ? 1 : 0.98 }}
              >
                <div className="absolute inset-0 bg-gradient-to-r from-blue-400 to-cyan-400 opacity-0 group-hover:opacity-20 transition-opacity" />
                <div className="relative flex items-center justify-center gap-2">
                  {isProviderLoading("credentials") ? (
                    <>
                      <Loader2 className="w-4 h-4 animate-spin" />
                      Signing in...
                    </>
                  ) : (
                    <>
                      Sign In
                      <ArrowRight className="w-4 h-4 group-hover:translate-x-1 transition-transform" />
                    </>
                  )}
                </div>
              </motion.button>

              <motion.div
                className="relative my-6"
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                transition={{ duration: 0.4, delay: 0.2 }}
              >
                <div className="absolute inset-0 flex items-center">
                  <div className="w-full border-t border-slate-700/40" />
                </div>
                <div className="relative flex justify-center text-xs">
                  <span className="px-2 bg-slate-950/40 text-slate-400 font-medium">
                    Or continue with
                  </span>
                </div>
              </motion.div>

              <motion.div
                className="grid grid-cols-3 gap-3"
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.4, delay: 0.25 }}
              >
                {/* Google Login */}
                <motion.button
                  type="button"
                  onClick={() => handleSocialLogin("google")}
                  disabled={isAnyLoginInProgress}
                  className={`flex items-center justify-center gap-2 bg-slate-900/50 hover:bg-slate-900/80 border border-slate-700/50 text-slate-300 hover:text-white py-3 rounded-xl transition-all disabled:cursor-not-allowed group ${
                    isProviderLoading("google")
                      ? "opacity-50"
                      : "hover:border-blue-500/50"
                  }`}
                  whileHover={{ scale: isAnyLoginInProgress ? 1 : 1.05 }}
                  whileTap={{ scale: isAnyLoginInProgress ? 1 : 0.95 }}
                >
                  {isProviderLoading("google") ? (
                    <Loader2 className="w-5 h-5 animate-spin" />
                  ) : (
                    <Google className="w-5 h-5 group-hover:text-blue-400 transition-colors" />
                  )}
                </motion.button>

                {/* GitHub Login */}
                <motion.button
                  type="button"
                  onClick={() => handleSocialLogin("github")}
                  disabled={isAnyLoginInProgress}
                  className={`flex items-center justify-center gap-2 bg-slate-900/50 hover:bg-slate-900/80 border border-slate-700/50 text-slate-300 hover:text-white py-3 rounded-xl transition-all disabled:cursor-not-allowed group ${
                    isProviderLoading("github")
                      ? "opacity-50"
                      : "hover:border-blue-500/50"
                  }`}
                  whileHover={{ scale: isAnyLoginInProgress ? 1 : 1.05 }}
                  whileTap={{ scale: isAnyLoginInProgress ? 1 : 0.95 }}
                >
                  {isProviderLoading("github") ? (
                    <Loader2 className="w-5 h-5 animate-spin" />
                  ) : (
                    <Github className="w-5 h-5 group-hover:text-blue-400 transition-colors" />
                  )}
                </motion.button>

                {/* Facebook Login */}
                <motion.button
                  type="button"
                  onClick={() => handleSocialLogin("facebook")}
                  disabled={isAnyLoginInProgress}
                  className={`flex items-center justify-center gap-2 bg-slate-900/50 hover:bg-slate-900/80 border border-slate-700/50 text-slate-300 hover:text-white py-3 rounded-xl transition-all disabled:cursor-not-allowed group ${
                    isProviderLoading("facebook")
                      ? "opacity-50"
                      : "hover:border-blue-500/50"
                  }`}
                  whileHover={{ scale: isAnyLoginInProgress ? 1 : 1.05 }}
                  whileTap={{ scale: isAnyLoginInProgress ? 1 : 0.95 }}
                >
                  {isProviderLoading("facebook") ? (
                    <Loader2 className="w-5 h-5 animate-spin" />
                  ) : (
                    <Facebook className="w-5 h-5 group-hover:text-blue-400 transition-colors" />
                  )}
                </motion.button>
              </motion.div>
            </form>

            <motion.div
              className="mt-6 sm:mt-8 text-center text-sm text-slate-400"
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              transition={{ duration: 0.4, delay: 0.3 }}
            >
              Don't have an account?{" "}
              <Link
                href="/credential/signup"
                className="text-blue-400 hover:text-blue-300 font-semibold transition-colors"
              >
                Sign up
              </Link>
            </motion.div>

            <motion.div
              className="mt-4 sm:mt-6 flex items-center justify-center gap-2 text-xs text-slate-500"
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              transition={{ duration: 0.4, delay: 0.35 }}
            >
              <Shield className="w-4 h-4" />
              Your data is encrypted and secure
            </motion.div>
          </AuthCard>
        </div>
      </div>

      <style jsx global>{`
        @keyframes pulse {
          0%,
          100% {
            opacity: 0.2;
          }
          50% {
            opacity: 0.3;
          }
        }
        .animate-pulse {
          animation: pulse 4s cubic-bezier(0.4, 0, 0.6, 1) infinite;
        }
        .animation-delay-2000 {
          animation-delay: 2s;
        }
        .animation-delay-4000 {
          animation-delay: 4s;
        }
      `}</style>
    </div>
  );
};

export default LoginPage;
