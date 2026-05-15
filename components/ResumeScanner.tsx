"use client";

import { useState, useCallback } from "react";
import { motion } from "framer-motion";
import {
  Upload,
  FileText,
  Sparkles,
  AlertCircle,
  ArrowLeft,
} from "lucide-react";
import ScannerLoader from "./ScannerLoader";

interface ResumeScannerProps {
  onScanComplete: (data: any) => void;
  onPrevious?: () => void;
  showPrevious?: boolean;
}

export default function ResumeScanner({
  onScanComplete,
  onPrevious,
  showPrevious = false,
}: ResumeScannerProps) {
  const [isScanning, setIsScanning] = useState(false);
  const [dragActive, setDragActive] = useState(false);
  const [uploadProgress, setUploadProgress] = useState(0);
  const [error, setError] = useState<string | null>(null);
  const [useAI, setUseAI] = useState(false); // Let user choose

  const handleDrag = useCallback((e: React.DragEvent) => {
    e.preventDefault();
    e.stopPropagation();
    if (e.type === "dragenter" || e.type === "dragover") {
      setDragActive(true);
    } else if (e.type === "dragleave") {
      setDragActive(false);
    }
  }, []);

  const handleDrop = useCallback(async (e: React.DragEvent) => {
    e.preventDefault();
    e.stopPropagation();
    setDragActive(false);
    setError(null);
    const files = e.dataTransfer.files;
    if (files && files[0]) {
      await uploadResume(files[0]);
    }
  }, []);

  const handleFileUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const files = e.target.files;
    if (files && files[0]) {
      setError(null);
      await uploadResume(files[0]);
    }
  };

  const uploadResume = async (file: File) => {
    setIsScanning(true);
    setUploadProgress(0);

    const interval = setInterval(() => {
      setUploadProgress((prev) => Math.min(prev + 10, 90));
    }, 300);

    try {
      const formData = new FormData();
      formData.append("resume", file);
      formData.append("useAI", useAI ? "true" : "false");

      const response = await fetch("/api/parse-resume", {
        method: "POST",
        body: formData,
      });

      const result = await response.json();

      if (result.success) {
        clearInterval(interval);
        setUploadProgress(100);
        setTimeout(() => {
          onScanComplete(result.data);
          setIsScanning(false);
        }, 1000);
      } else {
        setError(
          result.details ||
            "Could not parse resume. You can fill details manually.",
        );
        setTimeout(() => {
          onScanComplete({});
          setIsScanning(false);
        }, 2000);
      }
    } catch (error) {
      console.error("Upload error:", error);
      setError("Failed to upload resume. Please try again.");
      setTimeout(() => {
        onScanComplete({});
        setIsScanning(false);
      }, 2000);
    } finally {
      clearInterval(interval);
    }
  };

  if (isScanning) {
    return <ScannerLoader />;
  }

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      className="w-full max-w-4xl mx-auto"
    >
      {/* Previous Button */}
      {showPrevious && onPrevious && (
        <button
          onClick={onPrevious}
          className="mb-6 flex items-center gap-2 text-gray-400 hover:text-white transition-colors"
        >
          <ArrowLeft className="w-4 h-4" />
          Back to Previous Step
        </button>
      )}

      <div className="text-center mb-8">
        <motion.div
          initial={{ scale: 0 }}
          animate={{ scale: 1 }}
          transition={{ type: "spring", delay: 0.2 }}
          className="inline-flex items-center justify-center p-4 rounded-full bg-gradient-to-br from-blue-500/20 to-cyan-500/20 mb-4"
        >
          <Sparkles className="w-8 h-8 text-cyan-400" />
        </motion.div>
        <h2 className="text-3xl font-bold text-white mb-2">
          Upload Your Resume
        </h2>
        <p className="text-gray-400">
          Let AI extract your information automatically
        </p>
      </div>

      {/* AI Toggle Option */}
      <div className="mb-6 flex items-center justify-center gap-4">
        <label className="flex items-center gap-2 cursor-pointer">
          <input
            type="checkbox"
            checked={useAI}
            onChange={(e) => setUseAI(e.target.checked)}
            className="w-4 h-4 text-cyan-500 rounded focus:ring-cyan-500"
          />
          <span className="text-sm text-gray-300">
            Use AI for better extraction (uses API credits)
          </span>
        </label>
      </div>

      {error && (
        <div className="mb-4 p-4 bg-yellow-500/10 border border-yellow-500/30 rounded-xl flex items-start gap-3">
          <AlertCircle className="w-5 h-5 text-yellow-400 flex-shrink-0 mt-0.5" />
          <div className="flex-1">
            <p className="text-yellow-400 text-sm font-medium">Note:</p>
            <p className="text-gray-300 text-sm">{error}</p>
            <p className="text-gray-400 text-xs mt-1">
              You can fill your details manually in the next step.
            </p>
          </div>
        </div>
      )}

      <div
        onDragEnter={handleDrag}
        onDragLeave={handleDrag}
        onDragOver={handleDrag}
        onDrop={handleDrop}
        className={`
          relative border-2 border-dashed rounded-2xl p-12 text-center
          transition-all duration-300 cursor-pointer
          ${
            dragActive
              ? "border-cyan-500 bg-cyan-500/10"
              : "border-gray-600 hover:border-cyan-500/50 bg-gray-900/50"
          }
        `}
      >
        <input
          type="file"
          accept=".pdf,.doc,.docx,.txt"
          onChange={handleFileUpload}
          className="absolute inset-0 w-full h-full opacity-0 cursor-pointer"
        />

        <FileText className="w-16 h-16 text-cyan-400 mx-auto mb-4" />
        <p className="text-white font-medium mb-2">
          Drag & drop your resume here
        </p>
        <p className="text-gray-400 text-sm mb-4">
          Supports PDF, DOC, DOCX, TXT (Max 5MB)
        </p>
        <div className="inline-flex items-center gap-2 px-4 py-2 bg-gray-800 rounded-lg text-sm text-gray-300 hover:bg-gray-700 transition-colors">
          <Upload className="w-4 h-4" />
          Browse Files
        </div>
      </div>

      {uploadProgress > 0 && uploadProgress < 100 && (
        <div className="mt-4">
          <div className="h-1 bg-gray-800 rounded-full overflow-hidden">
            <div
              className="h-full bg-gradient-to-r from-blue-500 to-cyan-500 transition-all duration-300"
              style={{ width: `${uploadProgress}%` }}
            />
          </div>
          <p className="text-sm text-gray-400 mt-2 text-center">
            Uploading... {uploadProgress}%
          </p>
        </div>
      )}
    </motion.div>
  );
}
