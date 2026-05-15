"use client";

import React, { InputHTMLAttributes, forwardRef } from "react";
import { motion } from "framer-motion";
import { LucideIcon } from "lucide-react";

interface InputProps extends InputHTMLAttributes<HTMLInputElement> {
  label?: string;
  icon?: LucideIcon;
  error?: string;
  helperText?: string;
}

const Input = forwardRef<HTMLInputElement, InputProps>(
  ({ label, icon: Icon, error, helperText, className = "", ...props }, ref) => {
    return (
      <motion.div
        className="space-y-2"
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.4, ease: "easeOut" }}
      >
        {label && (
          <label className="block text-sm font-medium text-slate-200">
            {label}
          </label>
        )}
        <div className="relative group">
          {Icon && (
            <Icon className="absolute left-3.5 top-1/2 -translate-y-1/2 w-5 h-5 text-blue-400/60 group-focus-within:text-blue-400 transition-colors duration-300 pointer-events-none" />
          )}
          <input
            ref={ref}
            className={`
              w-full px-4 py-3 rounded-xl text-white
              bg-slate-900/50 border border-slate-700/50
              placeholder-slate-500 placeholder-opacity-60
              focus:outline-none focus:border-blue-500/70 focus:bg-slate-900/80
              focus:shadow-lg focus:shadow-blue-500/20
              transition-all duration-300
              ${Icon ? "pl-11" : ""}
              ${error ? "border-red-500/50 focus:border-red-500/70" : ""}
              ${className}
            `}
            {...props}
          />
        </div>
        {error && <p className="text-xs text-red-400">{error}</p>}
        {helperText && !error && (
          <p className="text-xs text-slate-400">{helperText}</p>
        )}
      </motion.div>
    );
  },
);

Input.displayName = "Input";

export default Input;
