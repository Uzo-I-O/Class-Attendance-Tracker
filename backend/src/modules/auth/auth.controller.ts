import type { Request, Response } from 'express';
import { AuthService } from './auth.service.js';
import { prisma } from '../../lib/prisma.js';
import { loginSchema, registerSchema } from './auth.validation.js';

export class AuthController {
  constructor(private readonly authService: AuthService = new AuthService(prisma)) {}

  async signup(req: Request, res: Response) {
    try {
      // Explicit validation
      const data = registerSchema.parse(req.body);
      const result = await this.authService.registerUser(data);
      res.status(201).json(result);
    } catch (error: any) {
     res.status(400).json({ error: error.message }); // Throw to global handler
    }
  }

  async login(req: Request, res: Response) {
    try {
      // Explicit validation
      const data = loginSchema.parse(req.body);
      const result = await this.authService.authenticateUser(data);
      res.status(200).json(result);
    } catch (error: any) {
     res.status(400).json({ error: error.message }); 
    }
  }

  async me(req: Request, res: Response) {
    try {
      const usersId = req.user?.id;
      const currentUser = await this.authService.getCurrentUser(usersId!);
      res.status(200).json(currentUser);
    } catch (error:any) {
      if (error.message === 'User not found') {
        res.status(404).json({error: error.message});
      } else {
        res.status(500).json({error: 'Internal server error'});
      }
    }
  }
}
