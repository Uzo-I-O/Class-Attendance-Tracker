import { PrismaClient } from '@prisma/client';
// Create a single PrismaClient instance for the entire application
// Generated client expects options; provide minimal valid config
export const prisma = new PrismaClient();