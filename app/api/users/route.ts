import { NextResponse } from "next/server";
import { PrismaClient } from "@prisma/client";
import { getServerSession } from "next-auth";

const prisma = new PrismaClient();

// GET - Fetch user profile
export async function GET() {
  try {
    const session = await getServerSession();

    console.log("Session in Profile API:", JSON.stringify(session, null, 2));

    if (!session || !session.user) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const userId = session.user.id;
    console.log("Fetching profile for user ID:", userId);

    if (!userId) {
      return NextResponse.json(
        { error: "User ID is missing from session" },
        { status: 400 },
      );
    }

    const user = await prisma.user.findUnique({
      where: { id: userId },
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

    const userId = session.user.id;
    if (!userId) {
      return NextResponse.json(
        { error: "User ID is missing from session" },
        { status: 400 },
      );
    }

    const body = await request.json();
    console.log("Updating profile for user ID:", userId);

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

    // Convert string arrays to proper format if needed
    const updateData: any = {
      ...body,
      isProfileComplete,
      updatedAt: new Date(),
    };

    // Convert yearsOfExperience and graduationYear to numbers if they're strings
    if (
      updateData.yearsOfExperience &&
      typeof updateData.yearsOfExperience === "string"
    ) {
      updateData.yearsOfExperience = parseInt(updateData.yearsOfExperience);
    }
    if (
      updateData.graduationYear &&
      typeof updateData.graduationYear === "string"
    ) {
      updateData.graduationYear = parseInt(updateData.graduationYear);
    }

    const updatedUser = await prisma.user.update({
      where: { id: userId },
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
