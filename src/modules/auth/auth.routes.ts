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

authRouter.post('/logout', authMiddleware, async(req, res) => {
    const token = req.headers.authorization?.split(' ')[1];
    if (token) {
        await prisma.blacklistedToken.create({data: {token}})
    }
    res.status(200).json({status: 'success', message: 'Logged out'})
});

export default authRouter;