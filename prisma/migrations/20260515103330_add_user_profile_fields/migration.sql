-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_User" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "email" TEXT NOT NULL,
    "name" TEXT,
    "avatar" TEXT,
    "provider" TEXT NOT NULL,
    "providerId" TEXT,
    "role" TEXT NOT NULL DEFAULT 'user',
    "emailVerified" DATETIME,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" DATETIME NOT NULL,
    "isProfileComplete" BOOLEAN NOT NULL DEFAULT false,
    "phoneNumber" TEXT,
    "dateOfBirth" DATETIME,
    "gender" TEXT,
    "currentLocation" TEXT,
    "currentJobTitle" TEXT,
    "currentCompany" TEXT,
    "yearsOfExperience" INTEGER,
    "industry" TEXT,
    "highestEducation" TEXT,
    "university" TEXT,
    "graduationYear" INTEGER,
    "fieldOfStudy" TEXT,
    "primarySkills" TEXT,
    "secondarySkills" TEXT,
    "certifications" TEXT,
    "languages" TEXT,
    "preferredWorkType" TEXT,
    "preferredJobRoles" TEXT,
    "targetIndustries" TEXT,
    "expectedSalary" TEXT,
    "noticePeriod" TEXT,
    "linkedinUrl" TEXT,
    "githubUrl" TEXT,
    "portfolioUrl" TEXT,
    "resumeUrl" TEXT,
    "additionalInfo" TEXT,
    "preferredInterviewLanguages" TEXT,
    "availableTimeSlots" TEXT
);
INSERT INTO "new_User" ("avatar", "createdAt", "email", "emailVerified", "id", "name", "provider", "providerId", "role", "updatedAt") SELECT "avatar", "createdAt", "email", "emailVerified", "id", "name", "provider", "providerId", "role", "updatedAt" FROM "User";
DROP TABLE "User";
ALTER TABLE "new_User" RENAME TO "User";
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
