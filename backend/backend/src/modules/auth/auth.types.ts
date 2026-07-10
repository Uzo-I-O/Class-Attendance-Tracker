// Define input shapes explicitly to avoid depending on zod's type helpers
export type RegisterInput = {
  email: string;
  name?: string | null;
  password: string;
  role: 'STUDENT' | 'LECTURER';
  studentId?: string | null | undefined;
  staffId?: string | null | undefined;
};

export type LoginInput = { identifier: string; password: string };

export interface TokenPayload {
  id: string;
  role: string;
}

export interface AuthResponse {
  token: string;
  user: { id: string; email: string; name: string; role: string };
}
