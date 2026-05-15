import "next-auth";
import { DefaultSession } from "next-auth";

declare module "next-auth" {
  interface User {
    id: string;
    role?: string;
    avatar?: string;
    provider?: string;
    isProfileComplete?: boolean;
  }

  interface Session {
    user: {
      id: string;
      role?: string;
      avatar?: string;
      provider?: string;
      isProfileComplete?: boolean;
    } & DefaultSession["user"];
  }
}

declare module "next-auth/jwt" {
  interface JWT {
    id: string;
    role?: string;
    provider?: string;
    picture?: string;
    isProfileComplete?: boolean;
  }
}
