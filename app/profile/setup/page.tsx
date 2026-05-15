"use client";

import { useState, useEffect } from "react";
import { useSession } from "next-auth/react";
import { useRouter } from "next/navigation";
import { motion, AnimatePresence } from "framer-motion";
import ResumeScanner from "@/components/ResumeScanner";
import ProfileForm from "@/components/ProfileForm";
import { ArrowLeft } from "lucide-react";

// Define types for scanned data
interface ScannedData {
  name?: string;
  email?: string;
  phoneNumber?: string;
  currentJobTitle?: string;
  currentCompany?: string;
  yearsOfExperience?: number;
  industry?: string;
  highestEducation?: string;
  university?: string;
  graduationYear?: number;
  fieldOfStudy?: string;
  primarySkills?: string[];
  secondarySkills?: string[];
  certifications?: string[];
  languages?: string[];
  linkedinUrl?: string;
  githubUrl?: string;
  portfolioUrl?: string;
}

// Define type for combined initial data
interface CombinedInitialData {
  name?: string;
  email?: string;
  phoneNumber?: string;
  currentJobTitle?: string;
  currentCompany?: string;
  yearsOfExperience?: number;
  industry?: string;
  highestEducation?: string;
  university?: string;
  graduationYear?: number;
  fieldOfStudy?: string;
  primarySkills?: string[] | string;
  secondarySkills?: string[] | string;
  certifications?: string[] | string;
  languages?: string[] | string;
  linkedinUrl?: string;
  githubUrl?: string;
  portfolioUrl?: string;
  [key: string]: unknown; // For other fields
}

export default function ProfileSetupPage() {
  const { data: session, status } = useSession();
  const router = useRouter();
  const [step, setStep] = useState<number>(1); // 1: Resume Upload, 2: Profile Form
  const [scannedData, setScannedData] = useState<ScannedData | null>(null);

  useEffect(() => {
    if (status === "unauthenticated") {
      router.push("/credential/login");
    }
  }, [status, router]);

  const handleScanComplete = (data: ScannedData) => {
    setScannedData(data);
    setStep(2);
  };

  const handleProfileSubmit = async (profileData: any) => {
    try {
      const response = await fetch("/api/user/profile", {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(profileData),
      });

      if (response.ok) {
        router.push("/dashboard");
      } else {
        const error = await response.json();
        console.error("Profile save error:", error);
      }
    } catch (error) {
      console.error("Error saving profile:", error);
    }
  };

  if (status === "loading") {
    return (
      <div className="min-h-screen flex items-center justify-center bg-black">
        <div className="animate-spin rounded-full h-12 w-12 border-t-2 border-b-2 border-cyan-500" />
      </div>
    );
  }

  // Convert session user data and remove null values
  const sessionUserData: CombinedInitialData = {};
  if (session?.user) {
    // Convert null to undefined for all fields
    if (session.user.name !== null && session.user.name !== undefined) {
      sessionUserData.name = session.user.name;
    }
    if (session.user.email !== null && session.user.email !== undefined) {
      sessionUserData.email = session.user.email;
    }
    if (session.user.image !== null && session.user.image !== undefined) {
      sessionUserData.avatar = session.user.image;
    }
  }

  // Convert scanned data and remove null/undefined
  const scannedDataCleaned: CombinedInitialData = {};
  if (scannedData) {
    Object.keys(scannedData).forEach((key) => {
      const value = scannedData[key as keyof ScannedData];
      if (value !== null && value !== undefined) {
        scannedDataCleaned[key] = value;
      }
    });
  }

  // Combine session user data with scanned data
  const combinedInitialData: CombinedInitialData = {
    ...sessionUserData,
    ...scannedDataCleaned,
  };

  return (
    <div className="min-h-screen bg-gradient-to-br from-black via-gray-900 to-black py-20 px-4">
      <div className="max-w-4xl mx-auto">
        {/* Progress Steps */}
        <div className="mb-12">
          <div className="flex justify-center items-center gap-4">
            {[1, 2].map((stepNumber) => (
              <div key={stepNumber} className="flex items-center">
                <div
                  className={`
                  w-10 h-10 rounded-full flex items-center justify-center font-semibold
                  ${
                    step >= stepNumber
                      ? "bg-gradient-to-r from-blue-500 to-cyan-500 text-white"
                      : "bg-gray-800 text-gray-400"
                  }
                `}
                >
                  {stepNumber}
                </div>
                {stepNumber < 2 && (
                  <div
                    className={`w-16 h-0.5 ${step > stepNumber ? "bg-cyan-500" : "bg-gray-800"}`}
                  />
                )}
              </div>
            ))}
          </div>
          <div className="flex justify-center gap-24 mt-2">
            <span className="text-sm text-gray-400">Upload Resume</span>
            <span className="text-sm text-gray-400">Complete Profile</span>
          </div>
        </div>

        {/* Step Content */}
        <AnimatePresence mode="wait">
          {step === 1 && (
            <motion.div
              key="step1"
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              exit={{ opacity: 0, x: 20 }}
            >
              <ResumeScanner onScanComplete={handleScanComplete} />
            </motion.div>
          )}

          {step === 2 && (
            <motion.div
              key="step2"
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              exit={{ opacity: 0, x: 20 }}
            >
              <div className="bg-gray-900/50 backdrop-blur-xl rounded-2xl border border-white/10 p-8">
                {/* Add Back Button */}
                <button
                  onClick={() => setStep(1)}
                  className="mb-6 flex items-center gap-2 text-gray-400 hover:text-white transition-colors"
                >
                  <ArrowLeft className="w-4 h-4" />
                  Back to Upload Resume
                </button>

                <div className="text-center mb-8">
                  <h2 className="text-3xl font-bold text-white mb-2">
                    Complete Your Profile
                  </h2>
                  <p className="text-gray-400">
                    Review and edit the extracted information
                  </p>
                </div>
                <ProfileForm
                  initialData={combinedInitialData}
                  onSubmit={handleProfileSubmit}
                />
              </div>
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}
