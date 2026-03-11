import type { AuthRequest } from '../middlewares/auth.middleware.js'; // Adjust import
import type { Response, NextFunction } from 'express';

import createHttpError from 'http-errors';

export function roleMiddleware(requiredRole: 'STUDENT' | 'LECTURER') {
  return (req: AuthRequest, res: Response, next: NextFunction) => {
    if (!req.user || req.user.role !== requiredRole) {
      throw createHttpError(403, `Requires ${requiredRole} role`);
    }
    next();
  };
}
