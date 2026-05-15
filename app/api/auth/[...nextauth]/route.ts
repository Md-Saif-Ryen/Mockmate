import NextAuth from "next-auth";
import CredentialsProvider from "next-auth/providers/credentials";
import GoogleProvider from "next-auth/providers/google";
import GitHubProvider from "next-auth/providers/github";
import { PrismaAdapter } from "@auth/prisma-adapter";
import { PrismaClient } from "@prisma/client";
import { demoUsers } from "@/types/demo-users";

const prisma = new PrismaClient();

const handler = NextAuth({
  adapter: PrismaAdapter(prisma),

  providers: [
    GoogleProvider({
      clientId: process.env.GOOGLE_CLIENT_ID!,
      clientSecret: process.env.GOOGLE_CLIENT_SECRET!,
      allowDangerousEmailAccountLinking: true,
    }),
    GitHubProvider({
      clientId: process.env.GITHUB_CLIENT_ID!,
      clientSecret: process.env.GITHUB_CLIENT_SECRET!,
      allowDangerousEmailAccountLinking: true,
    }),
    CredentialsProvider({
      name: "credentials",
      credentials: {
        email: { label: "Email", type: "email" },
        password: { label: "Password", type: "password" },
        rememberMe: { label: "Remember Me", type: "checkbox" },
      },
      async authorize(credentials) {
        try {
          if (!credentials?.email || !credentials?.password) {
            return null;
          }

          // Check demo users first
          const demoUser = demoUsers.find(
            (u) =>
              u.email.toLowerCase() === credentials.email.toLowerCase() &&
              u.password === credentials.password,
          );

          if (demoUser) {
            let dbUser = await prisma.user.findUnique({
              where: { email: demoUser.email },
            });

            if (!dbUser) {
              dbUser = await prisma.user.create({
                data: {
                  email: demoUser.email,
                  name: demoUser.name,
                  avatar: demoUser.avatar,
                  provider: "credentials",
                  role: demoUser.role,
                  isProfileComplete: false,
                },
              });
            }

            return {
              id: dbUser.id,
              email: dbUser.email,
              name: dbUser.name || demoUser.name,
              role: dbUser.role,
              avatar: dbUser.avatar || undefined,
            };
          }

          const dbUser = await prisma.user.findUnique({
            where: { email: credentials.email },
          });

          if (!dbUser) {
            return null;
          }

          return {
            id: dbUser.id,
            email: dbUser.email,
            name: dbUser.name,
            role: dbUser.role,
            avatar: dbUser.avatar || undefined,
          };
        } catch (error) {
          console.error("❌ Authorize error:", error);
          return null;
        }
      },
    }),
  ],

  callbacks: {
    async signIn({ user, account, profile }) {
      if (account?.provider === "google" || account?.provider === "github") {
        try {
          let existingUser = await prisma.user.findUnique({
            where: { email: user.email! },
          });

          if (existingUser) {
            if (existingUser.provider !== account.provider) {
              await prisma.user.update({
                where: { id: existingUser.id },
                data: { provider: account.provider },
              });
            }
            user.id = existingUser.id;
            return true;
          }

          // Create new user with isProfileComplete = false
          const newUser = await prisma.user.create({
            data: {
              email: user.email!,
              name: user.name || "User",
              avatar: user.image,
              provider: account.provider,
              role: "user",
              isProfileComplete: false,
            },
          });

          user.id = newUser.id;
          return true;
        } catch (error) {
          console.error("❌ OAuth signIn error:", error);
          return false;
        }
      }
      return true;
    },

    async jwt({ token, user, account }) {
      console.log("JWT Callback - User:", user);
      console.log("JWT Callback - Existing Token:", token);

      if (user) {
        token.id = user.id;
        token.email = user.email;
        token.name = user.name;
        token.role = user.role;
        token.picture = user.avatar || user.image||'';
      }

      return token;
    },

    async session({ session, token }) {
      console.log("Session Callback - Token:", token);
      console.log("Session Callback - Before:", session);

      if (session.user) {
        session.user.id = token.id as string;
        session.user.email = token.email as string;
        session.user.name = token.name as string;
        session.user.role = token.role as string;
        session.user.image = token.picture as string;
      }

      console.log("Session Callback - After:", session);
      return session;
    },

    async redirect({ url, baseUrl }) {
      if (url.includes("/dashboard")) {
        return `${baseUrl}/dashboard`;
      }
      if (url.startsWith("/")) {
        return `${baseUrl}${url}`;
      }
      return `${baseUrl}/dashboard`;
    },
  },

  pages: {
    signIn: "/credential/login",
    error: "/credential/login",
  },

  session: {
    strategy: "jwt",
    maxAge: 30 * 24 * 60 * 60,
  },

  secret: process.env.NEXTAUTH_SECRET,
  debug: true,
});

export { handler as GET, handler as POST };
