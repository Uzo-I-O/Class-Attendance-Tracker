import { PrismaClient } from '@prisma/client';
import { generateToken } from '../../utils/jwt.js';
import { hashPassword, verifyPassword } from '../../utils/password.js';
import type { RegisterInput, LoginInput } from './auth.types.js';
import createHttpError from 'http-errors';  // Added import


export class AuthService {
  constructor(private readonly prisma: PrismaClient) {}
  async registerUser(data: RegisterInput) {
    const { email, name, password, role, studentId, staffId } = data;

    // Validate role-specific fields
    if (role === 'STUDENT' && !studentId) throw createHttpError(400, 'Student ID required');
    if (role === 'LECTURER' && !staffId) throw createHttpError(400, 'Staff ID required');

    // Check uniqueness
    const existingById = await this.prisma.user.findFirst({
      where: role === 'STUDENT' ? { studentId: studentId! } : { staffId: staffId! }
    });
    if (existingById) throw createHttpError(409, `Duplicate ${role === 'STUDENT' ? 'student' : 'staff'} ID`);

    const existingEmail = await this.prisma.user.findUnique({ where: { email } });
    if (existingEmail) throw createHttpError(409, 'Email already exists');

    const hashedPassword = await hashPassword(password);

    const user = await this.prisma.user.create({
      data: { 
        email: email ?? null, 
        name: name ?? null,
        password: hashedPassword, 
        role, 
        studentId: role === 'STUDENT' ? studentId! : null, 
        staffId: role === 'LECTURER' ? staffId! : null 
      },
      select: { id: true, email: true, name: true, role: true, studentId: true, staffId: true }
    });

    const token = generateToken({id: user.id, role: user.role});

    return { token, user, message: 'User registered successfully' };
  }

  async getCurrentUser(userId: string) {
    const user = await this.prisma.user.findUnique({where: {id: userId}});
    if (!user) throw createHttpError(404, 'User not found');
    return {
      id: user.id,
      name: user.name,
      role: user.role,
      studentId: user.studentId,
      staffId: user.staffId
    }
  }

  async authenticateUser(data: LoginInput) {
    const { identifier, password } = data;

    const user = await this.prisma.user.findFirst({
      where: {
        OR: [{ studentId: identifier }, { staffId: identifier }, { email: identifier }]
      }
    });

    if (!user || !(await verifyPassword(password, user.password))) {
      throw createHttpError(401, 'Invalid credentials');
    }

    const token = generateToken({ id: user.id, role: user.role });

    return { token, user: { id: user.id, email: user.email, name: user.name, role: user.role } };
  }
}
