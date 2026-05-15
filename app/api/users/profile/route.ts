import { NextResponse } from "next/server";
import { PrismaClient } from "@prisma/client";
import { getServerSession } from "next-auth";

const prisma = new PrismaClient();

// GET - Fetch user profile
export async function GET() {
  try {
    const session = await getServerSession();

    console.log("Session in Profile API:", session);
    console.log("Session user:", session?.user);

    if (!session || !session.user) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    // Use email instead of id since id might be undefined
    const userEmail = session.user.email;
    console.log("Fetching profile for user email:", userEmail);

    if (!userEmail) {
      return NextResponse.json(
        { error: "User email is missing from session" },
        { status: 400 },
      );
    }

    const user = await prisma.user.findUnique({
      where: { email: userEmail }, // Use email instead of id
      select: {
        id: true,
        email: true,
        name: true,
        avatar: true,
        role: true,
        isProfileComplete: true,
        phoneNumber: true,
        dateOfBirth: true,
        gender: true,
        currentLocation: true,
        currentJobTitle: true,
        currentCompany: true,
        yearsOfExperience: true,
        industry: true,
        highestEducation: true,
        university: true,
        graduationYear: true,
        fieldOfStudy: true,
        primarySkills: true,
        secondarySkills: true,
        certifications: true,
        languages: true,
        preferredWorkType: true,
        preferredJobRoles: true,
        targetIndustries: true,
        expectedSalary: true,
        noticePeriod: true,
        linkedinUrl: true,
        githubUrl: true,
        portfolioUrl: true,
        resumeUrl: true,
        additionalInfo: true,
        preferredInterviewLanguages: true,
        availableTimeSlots: true,
      },
    });

    if (!user) {
      return NextResponse.json({ error: "User not found" }, { status: 404 });
    }

    console.log("Profile fetched successfully for:", user.email);
    console.log("Is profile complete:", user.isProfileComplete);

    return NextResponse.json({ success: true, user });
  } catch (error) {
    console.error("Error fetching profile:", error);
    return NextResponse.json(
      {
        error: "Failed to fetch profile",
        details: error instanceof Error ? error.message : "Unknown error",
      },
      { status: 500 },
    );
  }
}

// PUT - Update user profile
export async function PUT(request: Request) {
  try {
    const session = await getServerSession();

    if (!session || !session.user) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const userEmail = session.user.email;
    if (!userEmail) {
      return NextResponse.json(
        { error: "User email is missing from session" },
        { status: 400 },
      );
    }

    const body = await request.json();
    console.log("Updating profile for user email:", userEmail);

    // Check if all required fields are filled
    const requiredFields = [
      "phoneNumber",
      "dateOfBirth",
      "gender",
      "currentLocation",
      "currentJobTitle",
      "currentCompany",
      "yearsOfExperience",
      "industry",
      "highestEducation",
      "university",
      "graduationYear",
      "fieldOfStudy",
      "primarySkills",
      "preferredWorkType",
      "preferredJobRoles",
      "targetIndustries",
    ];

    const isProfileComplete = requiredFields.every((field) => {
      const value = body[field];
      return value !== undefined && value !== null && value !== "";
    });

    console.log("Profile complete status:", isProfileComplete);

    // Prepare update data
    const updateData: any = {
      isProfileComplete,
      updatedAt: new Date(),
    };

    // Only add fields that are present in the body
    const fieldsToUpdate = [
      "name",
      "phoneNumber",
      "dateOfBirth",
      "gender",
      "currentLocation",
      "currentJobTitle",
      "currentCompany",
      "industry",
      "highestEducation",
      "university",
      "fieldOfStudy",
      "secondarySkills",
      "certifications",
      "languages",
      "preferredWorkType",
      "expectedSalary",
      "noticePeriod",
      "linkedinUrl",
      "githubUrl",
      "portfolioUrl",
      "resumeUrl",
      "additionalInfo",
      "preferredInterviewLanguages",
      "availableTimeSlots",
    ];

    fieldsToUpdate.forEach((field) => {
      if (body[field] !== undefined && body[field] !== null) {
        updateData[field] = body[field];
      }
    });

    // Handle arrays (convert to string for storage)
    if (body.primarySkills && Array.isArray(body.primarySkills)) {
      updateData.primarySkills = body.primarySkills.join(",");
    } else if (body.primarySkills && typeof body.primarySkills === "string") {
      updateData.primarySkills = body.primarySkills;
    }

    if (body.secondarySkills && Array.isArray(body.secondarySkills)) {
      updateData.secondarySkills = body.secondarySkills.join(",");
    }

    if (body.preferredJobRoles && Array.isArray(body.preferredJobRoles)) {
      updateData.preferredJobRoles = body.preferredJobRoles.join(",");
    }

    if (body.targetIndustries && Array.isArray(body.targetIndustries)) {
      updateData.targetIndustries = body.targetIndustries.join(",");
    }

    // Handle numbers
    if (body.yearsOfExperience !== undefined) {
      updateData.yearsOfExperience =
        typeof body.yearsOfExperience === "string"
          ? parseInt(body.yearsOfExperience)
          : body.yearsOfExperience;
    }

    if (body.graduationYear !== undefined) {
      updateData.graduationYear =
        typeof body.graduationYear === "string"
          ? parseInt(body.graduationYear)
          : body.graduationYear;
    }

    // Handle date
    if (body.dateOfBirth) {
      updateData.dateOfBirth = new Date(body.dateOfBirth);
    }

    const updatedUser = await prisma.user.update({
      where: { email: userEmail }, // Use email instead of id
      data: updateData,
    });

    console.log("Profile updated successfully for:", updatedUser.email);
    return NextResponse.json({
      success: true,
      user: updatedUser,
      isProfileComplete,
    });
  } catch (error) {
    console.error("Error updating profile:", error);
    return NextResponse.json(
      {
        error: "Failed to update profile",
        details: error instanceof Error ? error.message : "Unknown error",
      },
      { status: 500 },
    );
  }
}
