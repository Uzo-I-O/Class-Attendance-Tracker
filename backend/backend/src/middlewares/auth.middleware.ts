import type { Request, Response, NextFunction } from 'express';
import { verifyToken } from '../utils/jwt.js';
import createHttpError from 'http-errors';
import type { Role } from '../../generated/prisma/enums.js';

export interface AuthRequest extends Request {
  user?: { id: string; role: Role };
}

export function authMiddleware(req: AuthRequest, res: Response, next: NextFunction) {
  const authHeader = req.headers.authorization;
  if (!authHeader?.startsWith('Bearer ')) {
    // throw createHttpError(401, 'Missing or invalid token');
        return res.status(401).json({ error: 'Missing or invalid token' });

  }

  try {
    const token = authHeader.split(' ')[1];
    if (!token) throw createHttpError(401, 'Missing token');
    req.user = verifyToken(token);
    next();
  } catch {
    // throw createHttpError(401, 'Invalid token');
        return res.status(401).json({ error: 'Invalid token' });

  }
}
