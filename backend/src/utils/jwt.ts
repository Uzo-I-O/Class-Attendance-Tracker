import jwt from 'jsonwebtoken';
import type { Role } from '../../generated/prisma/enums.js';

const options: any = { expiresIn: process.env.JWT_EXPIRES_IN || '7d' };

export function generateToken(payload: { id: string; role: string }): string {
  return jwt.sign(payload, process.env.JWT_SECRET!, options);
}

export function verifyToken(token: string): { id: string; role: Role } {
  return jwt.verify(token, process.env.JWT_SECRET!) as { id: string; role: Role };
}
