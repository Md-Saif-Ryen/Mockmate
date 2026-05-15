// components/VoiceWave.tsx
"use client";

import { useEffect, useRef } from "react";
import gsap from "gsap";

interface VoiceWaveProps {
  isActive?: boolean;
}

export default function VoiceWave({ isActive = true }: VoiceWaveProps) {
  const barsRef = useRef<(HTMLDivElement | null)[]>([]);

  useEffect(() => {
    if (isActive) {
      barsRef.current.forEach((bar, index) => {
        if (bar) {
          gsap.to(bar, {
            duration: 0.8,
            height: () => {
              const heights = [8, 24, 40, 16, 28];
              return heights[index % heights.length];
            },
            repeat: -1,
            yoyo: true,
            ease: "power1.inOut",
            delay: index * 0.1,
          });
        }
      });
    } else {
      barsRef.current.forEach((bar) => {
        if (bar) {
          gsap.killTweensOf(bar);
          gsap.to(bar, {
            duration: 0.3,
            height: 8,
          });
        }
      });
    }
  }, [isActive]);

  return (
    <div className="voice-wave">
      {[0, 1, 2, 3, 4].map((_, index) => (
        <div
          key={index}
          ref={(el) => {
            barsRef.current[index] = el;
          }}
          className="wave-bar"
          style={{ height: "8px" }}
        />
      ))}
    </div>
  );
}
