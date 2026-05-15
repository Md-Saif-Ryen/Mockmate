// lib/demo-users.ts (not types/demo-users.ts)
export interface DemoUser {
  id: string;
  email: string;
  password: string;
  name: string;
  role: string;
  avatar?: string;
}

export const demoUsers: DemoUser[] = [
  {
    id: "1",
    email: "demo@mockmate.com",
    password: "Demo@123",
    name: "Demo User",
    role: "user",
    avatar:
      "https://ui-avatars.com/api/?name=Demo+User&background=2563eb&color=fff",
  },
  {
    id: "2",
    email: "john@example.com",
    password: "John@123",
    name: "John Doe",
    role: "user",
    avatar:
      "https://ui-avatars.com/api/?name=John+Doe&background=2563eb&color=fff",
  },
  {
    id: "3",
    email: "jane@example.com",
    password: "Jane@123",
    name: "Jane Smith",
    role: "premium",
    avatar:
      "https://ui-avatars.com/api/?name=Jane+Smith&background=2563eb&color=fff",
  },
];
