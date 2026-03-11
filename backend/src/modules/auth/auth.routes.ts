import { Router } from 'express';
import { AuthService } from './auth.service.js';
import { AuthController } from './auth.controller.js';
import { prisma } from '../../lib/prisma.js';
import { authMiddleware } from '../../middlewares/auth.middleware.js';

const authRouter = Router();
const authService = new AuthService(prisma);
const authController = new AuthController(authService);

authRouter.post('/signup', authController.signup.bind(authController));
authRouter.post('/login', authController.login.bind(authController)); 

authRouter.get('/me', authMiddleware, authController.me.bind(authController)); // Protected route to get current user info

export default authRouter;