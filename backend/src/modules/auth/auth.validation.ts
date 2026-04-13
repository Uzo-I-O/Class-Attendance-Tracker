import { z } from 'zod';

export const registerSchema = z.object({
  name: z.string().min(1, 'Name is required'),
  email: z.string().email('Invalid email'),
  password: z.string().min(8, 'Password min 8 chars'),
  role: z.enum(['STUDENT', 'LECTURER']),
  studentId: z.string().optional(),
  staffId: z.string().optional()
});

export const loginSchema = z.object({
  identifier: z.string().min(1),
  password: z.string().min(1)
});

export { z } from 'zod';
