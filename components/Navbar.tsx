"use client";

import { useState, useEffect } from "react";
import { motion, AnimatePresence } from "framer-motion";
import Link from "next/link";
import Image from "next/image";
import { useSession, signOut } from "next-auth/react";
import { useRouter } from "next/navigation";
import {
  User,
  LogOut,
  Settings,
  ChevronDown,
  LayoutDashboard,
  Sparkles,
  Shield,
  Activity,
  Moon,
  Sun,
} from "lucide-react";

export default function Navbar() {
  const { data: session, status } = useSession();
  const router = useRouter();
  const [scrolled, setScrolled] = useState(false);
  const [isDropdownOpen, setIsDropdownOpen] = useState(false);
  const [isDarkMode, setIsDarkMode] = useState(true);
  const [isSigningOut, setIsSigningOut] = useState(false);

  useEffect(() => {
    const handleScroll = () => {
      setScrolled(window.scrollY > 20);
    };
    window.addEventListener("scroll", handleScroll);
    return () => window.removeEventListener("scroll", handleScroll);
  }, []);

  // Close dropdown when clicking outside
  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      const target = event.target as HTMLElement;
      if (!target.closest(".user-dropdown")) {
        setIsDropdownOpen(false);
      }
    };
    document.addEventListener("click", handleClickOutside);
    return () => document.removeEventListener("click", handleClickOutside);
  }, []);

  const handleSmoothScroll = (
    e: React.MouseEvent<HTMLAnchorElement>,
    sectionId: string,
  ) => {
    e.preventDefault();
    const element = document.getElementById(sectionId);
    if (element) {
      element.scrollIntoView({ behavior: "smooth" });
    }
  };

  const handleSignOut = async () => {
    setIsSigningOut(true);
    try {
      await signOut({
        redirect: true,
        callbackUrl: "/",
      });
    } catch (error) {
      console.error("Sign out error:", error);
      setIsSigningOut(false);
    }
  };

  const isAuthenticated = status === "authenticated";
  const user = session?.user;
  const userEmail = user?.email || "";
  const userName = user?.name || userEmail.split("@")[0] || "User";
  const userAvatar = user?.image || user?.avatar;

  // Get initials for avatar fallback
  const getInitials = () => {
    if (userName) {
      const nameParts = userName.split(" ");
      if (nameParts.length >= 2) {
        return `${nameParts[0].charAt(0)}${nameParts[1].charAt(0)}`.toUpperCase();
      }
      return userName.charAt(0).toUpperCase();
    }
    return userEmail.charAt(0).toUpperCase();
  };

  const userInitial = getInitials();

  // Generate random gradient for avatar fallback
  const getAvatarGradient = () => {
    const gradients = [
      "from-purple-500 to-pink-500",
      "from-blue-500 to-cyan-500",
      "from-green-500 to-emerald-500",
      "from-orange-500 to-red-500",
      "from-indigo-500 to-purple-500",
      "from-rose-500 to-pink-500",
    ];
    const hash = userName.length + userEmail.length;
    return gradients[hash % gradients.length];
  };

  const toggleTheme = () => {
    setIsDarkMode(!isDarkMode);
    // Add theme toggle logic here if needed
  };

  return (
    <>
      <motion.nav
        initial={{ y: -100 }}
        animate={{ y: 0 }}
        transition={{ duration: 0.5, type: "spring", stiffness: 100 }}
        className={`fixed top-0 w-full z-50 transition-all duration-500 ${
          scrolled
            ? "bg-black/80 backdrop-blur-xl border-b border-white/10 shadow-2xl"
            : "bg-black/50 backdrop-blur-md"
        }`}
      >
        <div className="flex justify-between items-center h-20 px-4 sm:px-6 lg:px-8 max-w-7xl mx-auto">
          {/* Logo with AI Design */}
          <motion.div
            whileHover={{ scale: 1.05 }}
            whileTap={{ scale: 0.95 }}
            className="relative group cursor-pointer"
          >
            <Link href="/" className="flex items-center gap-3">
              {/* Logo Image from public folder */}
              <div className="relative w-10 h-10">
                <Image
                  src="/images/logo/mockmate_logo.png"
                  alt="MockMate Logo"
                  width={40}
                  height={40}
                  className="rounded-xl object-cover"
                  priority
                />
                {/* Animated ring around logo */}
                <motion.div
                  className="absolute inset-0 rounded-xl border-2 border-primary/50"
                  animate={{
                    scale: [1, 1.2, 1],
                    opacity: [0.5, 0, 0.5],
                  }}
                  transition={{
                    duration: 2,
                    repeat: Infinity,
                    ease: "easeInOut",
                  }}
                />
              </div>

              {/* Logo Text with AI Glow */}
              <div className="relative">
                <span className="font-bold text-2xl bg-gradient-to-r from-blue-400 via-cyan-400 to-blue-400 bg-clip-text text-transparent">
                  MockMate
                </span>
                <motion.div
                  className="absolute -inset-1 bg-gradient-to-r from-blue-500/20 to-cyan-500/20 blur-xl rounded-full"
                  animate={{
                    opacity: [0.3, 0.6, 0.3],
                  }}
                  transition={{
                    duration: 2,
                    repeat: Infinity,
                  }}
                />
              </div>

              {/* AI Badge */}
              <motion.div
                initial={{ opacity: 0, scale: 0 }}
                animate={{ opacity: 1, scale: 1 }}
                transition={{ delay: 0.5 }}
                className="hidden lg:flex items-center gap-1 px-2 py-0.5 rounded-full bg-gradient-to-r from-blue-500/20 to-cyan-500/20 border border-blue-500/30 text-xs"
              >
                <Sparkles className="w-3 h-3 text-blue-400" />
                <span className="text-blue-300">AI Powered</span>
              </motion.div>
            </Link>
          </motion.div>

          {/* Desktop Navigation Links */}
          <div className="hidden md:flex items-center space-x-8">
            {[
              { name: "Features", href: "#features", icon: Sparkles },
              { name: "Pricing", href: "#pricing", icon: Activity },
              { name: "Security", href: "#security", icon: Shield },
            ].map((item) => (
              <a
                key={item.name}
                href={item.href}
                onClick={(e) => handleSmoothScroll(e, item.href.slice(1))}
                className="group relative text-gray-300 hover:text-white transition-colors font-medium text-sm"
              >
                <span className="relative z-10">{item.name}</span>
                <motion.div
                  className="absolute inset-x-0 -bottom-1 h-0.5 bg-gradient-to-r from-blue-500 to-cyan-500 rounded-full"
                  initial={{ scaleX: 0 }}
                  whileHover={{ scaleX: 1 }}
                  transition={{ duration: 0.3 }}
                />
              </a>
            ))}

            {/* Dashboard Link - Only for logged in users */}
            {isAuthenticated && (
              <Link
                href="/dashboard"
                className="group relative flex items-center gap-2 text-gray-300 hover:text-white transition-colors font-medium text-sm"
              >
                <LayoutDashboard className="w-4 h-4" />
                <span>Dashboard</span>
                <motion.div
                  className="absolute inset-x-0 -bottom-1 h-0.5 bg-gradient-to-r from-blue-500 to-cyan-500 rounded-full"
                  initial={{ scaleX: 0 }}
                  whileHover={{ scaleX: 1 }}
                  transition={{ duration: 0.3 }}
                />
              </Link>
            )}
          </div>

          {/* Auth Section */}
          <div className="flex items-center gap-3">
            {/* Theme Toggle Button */}
            <motion.button
              whileHover={{ scale: 1.1 }}
              whileTap={{ scale: 0.9 }}
              onClick={toggleTheme}
              className="p-2 rounded-lg bg-white/5 hover:bg-white/10 transition-colors"
            >
              {isDarkMode ? (
                <Sun className="w-4 h-4 text-yellow-400" />
              ) : (
                <Moon className="w-4 h-4 text-blue-400" />
              )}
            </motion.button>

            {!isAuthenticated ? (
              // Show Login/Signup buttons for non-authenticated users
              <>
                <Link href="/credential/login">
                  <motion.button
                    whileHover={{ scale: 1.05 }}
                    whileTap={{ scale: 0.95 }}
                    className="px-5 py-2 rounded-xl bg-transparent border border-blue-500 text-blue-400 font-semibold text-sm transition-all hover:shadow-lg hover:shadow-blue-500/20"
                  >
                    Sign In
                  </motion.button>
                </Link>
                <Link href="/credential/signup">
                  <motion.button
                    whileHover={{ scale: 1.05 }}
                    whileTap={{ scale: 0.95 }}
                    className="px-5 py-2 rounded-xl bg-gradient-to-r from-blue-600 to-cyan-600 text-white font-semibold text-sm transition-all hover:shadow-lg hover:shadow-blue-500/30"
                  >
                    Get Started
                  </motion.button>
                </Link>
              </>
            ) : (
              // User Profile Dropdown
              <div className="relative user-dropdown">
                <motion.button
                  whileHover={{ scale: 1.02 }}
                  whileTap={{ scale: 0.98 }}
                  onClick={() => setIsDropdownOpen(!isDropdownOpen)}
                  className="flex items-center gap-3 px-3 py-2 rounded-xl bg-white/5 hover:bg-white/10 transition-all duration-300 border border-white/10 hover:border-white/20"
                >
                  {/* User Avatar - Show Image if available, else initials */}
                  <div className="relative">
                    {userAvatar ? (
                      <div className="relative w-9 h-9 rounded-full overflow-hidden ring-2 ring-blue-500/50">
                        <img
                          src={userAvatar}
                          alt={userName}
                          className="w-full h-full object-cover"
                        />
                      </div>
                    ) : (
                      <div
                        className={`w-9 h-9 rounded-full bg-gradient-to-br ${getAvatarGradient()} flex items-center justify-center text-white font-bold text-sm ring-2 ring-blue-500/50`}
                      >
                        {userInitial}
                      </div>
                    )}

                    {/* Online status indicator */}
                    <div className="absolute -bottom-0.5 -right-0.5 w-3 h-3 bg-green-500 rounded-full ring-2 ring-black" />
                  </div>

                  {/* User Info */}
                  <div className="hidden sm:block text-left">
                    <p className="text-sm font-semibold text-white">
                      {userName}
                    </p>
                    <p className="text-xs text-gray-400">{userEmail}</p>
                  </div>

                  {/* Chevron Icon */}
                  <ChevronDown
                    className={`w-4 h-4 text-gray-400 transition-transform duration-300 ${
                      isDropdownOpen ? "rotate-180" : ""
                    }`}
                  />
                </motion.button>

                {/* Dropdown Menu */}
                <AnimatePresence>
                  {isDropdownOpen && (
                    <motion.div
                      initial={{ opacity: 0, y: -10, scale: 0.95 }}
                      animate={{ opacity: 1, y: 0, scale: 1 }}
                      exit={{ opacity: 0, y: -10, scale: 0.95 }}
                      transition={{ duration: 0.2 }}
                      className="absolute right-0 mt-2 w-72 bg-black/95 backdrop-blur-xl rounded-xl border border-white/10 shadow-2xl overflow-hidden"
                    >
                      {/* User Header */}
                      <div className="p-4 border-b border-white/10 bg-gradient-to-r from-blue-500/5 to-cyan-500/5">
                        <div className="flex items-center gap-3">
                          {userAvatar ? (
                            <div className="relative w-9 h-9 rounded-full overflow-hidden ring-2 ring-blue-500/50">
                              <img
                                src={userAvatar}
                                alt={userName}
                                className="w-full h-full object-cover"
                              />
                            </div>
                          ) : (
                            <div
                              className={`w-12 h-12 rounded-full bg-gradient-to-br ${getAvatarGradient()} flex items-center justify-center text-white font-bold text-lg`}
                            >
                              {userInitial}
                            </div>
                          )}
                          <div>
                            <p className="text-sm font-semibold text-white">
                              {userName}
                            </p>
                            <p className="text-xs text-gray-400 mt-0.5">
                              {userEmail}
                            </p>
                          </div>
                        </div>
                      </div>

                      {/* Menu Items */}
                      <div className="py-2">
                        <Link
                          href="/dashboard"
                          className="flex items-center gap-3 px-4 py-2.5 text-sm text-gray-300 hover:text-white hover:bg-white/10 transition-all duration-200 group"
                          onClick={() => setIsDropdownOpen(false)}
                        >
                          <LayoutDashboard className="w-4 h-4 text-blue-400 group-hover:scale-110 transition-transform" />
                          Dashboard
                        </Link>

                        <Link
                          href="/profile"
                          className="flex items-center gap-3 px-4 py-2.5 text-sm text-gray-300 hover:text-white hover:bg-white/10 transition-all duration-200 group"
                          onClick={() => setIsDropdownOpen(false)}
                        >
                          <User className="w-4 h-4 text-cyan-400 group-hover:scale-110 transition-transform" />
                          Profile Settings
                        </Link>

                        <Link
                          href="/settings"
                          className="flex items-center gap-3 px-4 py-2.5 text-sm text-gray-300 hover:text-white hover:bg-white/10 transition-all duration-200 group"
                          onClick={() => setIsDropdownOpen(false)}
                        >
                          <Settings className="w-4 h-4 text-purple-400 group-hover:scale-110 transition-transform" />
                          Account Settings
                        </Link>
                      </div>

                      {/* Sign Out Button */}
                      <div className="border-t border-white/10 py-2">
                        <button
                          onClick={() => {
                            setIsDropdownOpen(false);
                            handleSignOut();
                          }}
                          disabled={isSigningOut}
                          className="w-full flex items-center gap-3 px-4 py-2.5 text-sm text-red-400 hover:text-red-300 hover:bg-red-500/10 transition-all duration-200 group disabled:opacity-50 disabled:cursor-not-allowed"
                        >
                          {isSigningOut ? (
                            <>
                              <motion.div
                                animate={{ rotate: 360 }}
                                transition={{ duration: 1, repeat: Infinity }}
                                className="w-4 h-4 border-2 border-red-400 border-t-transparent rounded-full"
                              />
                              Signing out...
                            </>
                          ) : (
                            <>
                              <LogOut className="w-4 h-4 group-hover:scale-110 transition-transform" />
                              Sign Out
                            </>
                          )}
                        </button>
                      </div>
                    </motion.div>
                  )}
                </AnimatePresence>
              </div>
            )}
          </div>
        </div>
      </motion.nav>

      {/* Add padding to prevent content from going under navbar */}
      <div className="h-20" />
    </>
  );
}
