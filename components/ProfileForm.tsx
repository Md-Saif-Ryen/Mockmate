"use client";

import { useState, useEffect } from "react";
import {
  Save,
  User,
  Briefcase,
  GraduationCap,
  Code,
  Globe,
  Mail,
  Phone,
  MapPin,
  Link as LinkIcon,
  Languages,
  FileText,
} from "lucide-react";

interface ProfileFormProps {
  initialData?: any;
  onSubmit: (data: any) => void;
}

export default function ProfileForm({
  initialData = {},
  onSubmit,
}: ProfileFormProps) {
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    phoneNumber: "",
    currentLocation: "",
    currentJobTitle: "",
    currentCompany: "",
    yearsOfExperience: "",
    industry: "",
    highestEducation: "",
    university: "",
    graduationYear: "",
    fieldOfStudy: "",
    primarySkills: "",
    languages: "",
    linkedinUrl: "",
    githubUrl: "",
    portfolioUrl: "",
    additionalInfo: "",
  });

  useEffect(() => {
    if (initialData && Object.keys(initialData).length > 0) {
      console.log("📋 ProfileForm - Initial data received:", initialData);

      // Try multiple paths to get data
      const personalInfo = initialData.personalInfo || {};
      const workExp = initialData.workExperience?.[0] || {};
      const edu = initialData.education?.[0] || {};
      const skills = initialData.skills || {};

      setFormData({
        // Personal
        name: personalInfo.fullName || initialData.name || "",
        email: personalInfo.email || initialData.email || "",
        phoneNumber: personalInfo.phone || initialData.phoneNumber || "",
        currentLocation:
          personalInfo.location || initialData.currentLocation || "",

        // Professional
        currentJobTitle: workExp.title || initialData.currentJobTitle || "",
        currentCompany: workExp.company || initialData.currentCompany || "",
        yearsOfExperience: initialData.yearsOfExperience?.toString() || "",
        industry: initialData.industry || "",

        // Education
        highestEducation: edu.degree || initialData.highestEducation || "",
        university: edu.institution || initialData.university || "",
        graduationYear:
          edu.year?.toString() || initialData.graduationYear?.toString() || "",
        fieldOfStudy: edu.fieldOfStudy || initialData.fieldOfStudy || "",

        // Skills
        primarySkills: Array.isArray(skills.technical)
          ? skills.technical.join(", ")
          : Array.isArray(initialData.primarySkills)
            ? initialData.primarySkills.join(", ")
            : typeof initialData.primarySkills === "string"
              ? initialData.primarySkills
              : "",
        languages: Array.isArray(skills.languages)
          ? skills.languages.join(", ")
          : Array.isArray(initialData.languages)
            ? initialData.languages.join(", ")
            : typeof initialData.languages === "string"
              ? initialData.languages
              : "",

        // Links
        linkedinUrl: personalInfo.linkedin || initialData.linkedinUrl || "",
        githubUrl: personalInfo.github || initialData.githubUrl || "",
        portfolioUrl: personalInfo.portfolio || initialData.portfolioUrl || "",

        // Additional
        additionalInfo: initialData.summary || initialData.additionalInfo || "",
      });

      console.log("✅ Form data updated:", Object.keys(formData));
    }
  }, [initialData]);

  const handleChange = (
    e: React.ChangeEvent<
      HTMLInputElement | HTMLSelectElement | HTMLTextAreaElement
    >,
  ) => {
    setFormData({ ...formData, [e.target.name]: e.target.value });
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();

    const splitToArray = (str: string): string[] => {
      if (!str) return [];
      return str
        .split(",")
        .map((s) => s.trim())
        .filter(Boolean);
    };

    const processedData = {
      ...formData,
      primarySkills: splitToArray(formData.primarySkills),
      languages: splitToArray(formData.languages),
      yearsOfExperience: parseInt(formData.yearsOfExperience) || 0,
      graduationYear: parseInt(formData.graduationYear) || 0,
    };

    onSubmit(processedData);
  };

  return (
    <form onSubmit={handleSubmit} className="space-y-6">
      {/* Personal Information */}
      <div className="bg-gray-900/30 rounded-xl p-6 border border-white/10">
        <h3 className="flex items-center gap-2 text-lg font-semibold text-white mb-4">
          <User className="w-5 h-5 text-blue-400" />
          Personal Information
        </h3>
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <input
            type="text"
            name="name"
            value={formData.name}
            onChange={handleChange}
            placeholder="Full Name"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="email"
            name="email"
            value={formData.email}
            onChange={handleChange}
            placeholder="Email"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="tel"
            name="phoneNumber"
            value={formData.phoneNumber}
            onChange={handleChange}
            placeholder="Phone Number"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="text"
            name="currentLocation"
            value={formData.currentLocation}
            onChange={handleChange}
            placeholder="Location"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
        </div>
      </div>

      {/* Professional Information */}
      <div className="bg-gray-900/30 rounded-xl p-6 border border-white/10">
        <h3 className="flex items-center gap-2 text-lg font-semibold text-white mb-4">
          <Briefcase className="w-5 h-5 text-cyan-400" />
          Professional Information
        </h3>
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <input
            type="text"
            name="currentJobTitle"
            value={formData.currentJobTitle}
            onChange={handleChange}
            placeholder="Current Job Title"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="text"
            name="currentCompany"
            value={formData.currentCompany}
            onChange={handleChange}
            placeholder="Current Company"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="number"
            name="yearsOfExperience"
            value={formData.yearsOfExperience}
            onChange={handleChange}
            placeholder="Years of Experience"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="text"
            name="industry"
            value={formData.industry}
            onChange={handleChange}
            placeholder="Industry"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
        </div>
      </div>

      {/* Education */}
      <div className="bg-gray-900/30 rounded-xl p-6 border border-white/10">
        <h3 className="flex items-center gap-2 text-lg font-semibold text-white mb-4">
          <GraduationCap className="w-5 h-5 text-purple-400" />
          Education
        </h3>
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <input
            type="text"
            name="highestEducation"
            value={formData.highestEducation}
            onChange={handleChange}
            placeholder="Highest Education"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="text"
            name="university"
            value={formData.university}
            onChange={handleChange}
            placeholder="University"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="number"
            name="graduationYear"
            value={formData.graduationYear}
            onChange={handleChange}
            placeholder="Graduation Year"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="text"
            name="fieldOfStudy"
            value={formData.fieldOfStudy}
            onChange={handleChange}
            placeholder="Field of Study"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
        </div>
      </div>

      {/* Skills */}
      <div className="bg-gray-900/30 rounded-xl p-6 border border-white/10">
        <h3 className="flex items-center gap-2 text-lg font-semibold text-white mb-4">
          <Code className="w-5 h-5 text-green-400" />
          Skills
        </h3>
        <div className="space-y-4">
          <textarea
            name="primarySkills"
            value={formData.primarySkills}
            onChange={handleChange}
            placeholder="Technical Skills (comma-separated)"
            className="w-full px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
            rows={2}
          />
          <textarea
            name="languages"
            value={formData.languages}
            onChange={handleChange}
            placeholder="Languages (comma-separated)"
            className="w-full px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
            rows={2}
          />
        </div>
      </div>

      {/* Links */}
      <div className="bg-gray-900/30 rounded-xl p-6 border border-white/10">
        <h3 className="flex items-center gap-2 text-lg font-semibold text-white mb-4">
          <LinkIcon className="w-5 h-5 text-blue-400" />
          Online Presence
        </h3>
        <div className="grid grid-cols-1 gap-4">
          <input
            type="url"
            name="linkedinUrl"
            value={formData.linkedinUrl}
            onChange={handleChange}
            placeholder="LinkedIn URL"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="url"
            name="githubUrl"
            value={formData.githubUrl}
            onChange={handleChange}
            placeholder="GitHub URL"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <input
            type="url"
            name="portfolioUrl"
            value={formData.portfolioUrl}
            onChange={handleChange}
            placeholder="Portfolio URL"
            className="px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
          />
          <textarea
            name="additionalInfo"
            value={formData.additionalInfo}
            onChange={handleChange}
            placeholder="Additional Information"
            className="w-full px-4 py-2.5 bg-gray-800/50 border border-gray-700 rounded-lg text-white"
            rows={3}
          />
        </div>
      </div>

      <div className="flex justify-end pt-4">
        <button
          type="submit"
          className="px-6 py-3 bg-gradient-to-r from-blue-600 to-cyan-600 hover:from-blue-500 hover:to-cyan-500 text-white font-semibold rounded-xl transition-all duration-300 flex items-center gap-2"
        >
          <Save className="w-4 h-4" />
          Save Profile
        </button>
      </div>
    </form>
  );
}
