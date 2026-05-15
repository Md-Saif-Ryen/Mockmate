// components/AnimatedCounter.tsx
"use client";

import { useEffect, useRef } from "react";
import gsap from "gsap";

interface AnimatedCounterProps {
  value: number;
  suffix?: string;
  duration?: number;
}

export default function AnimatedCounter({
  value,
  suffix = "%",
  duration = 2,
}: AnimatedCounterProps) {
  const counterRef = useRef<HTMLSpanElement>(null);

  useEffect(() => {
    if (counterRef.current) {
      gsap.fromTo(
        counterRef.current,
        { innerHTML: 0 },
        {
          innerHTML: value,
          duration: duration,
          snap: { innerHTML: 1 },
          ease: "power2.out",
          onUpdate: function () {
            if (counterRef.current) {
              counterRef.current.innerHTML =
                Math.floor(parseFloat(counterRef.current.innerHTML)) + suffix;
            }
          },
        },
      );
    }
  }, [value, duration, suffix]);

  return <span ref={counterRef}>0{suffix}</span>;
}
