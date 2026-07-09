import { Router } from 'express';
import { prisma } from '../../lib/prisma.js';
import { AttendanceService } from './attendance.service.js';
import { AttendanceController } from './attendance.controller.js';
import { authMiddleware } from '../../middlewares/auth.middleware.js';
import { roleMiddleware } from '../../middlewares/role.middleware.js';
import { Role } from '@prisma/client';

const attendanceRouter = Router();
const attendanceService = new AttendanceService(prisma);
const attendanceController = new AttendanceController(attendanceService);

attendanceRouter.post('/session', authMiddleware, roleMiddleware(Role.LECTURER), attendanceController.makeSession.bind(attendanceController));
attendanceRouter.post('/mark', authMiddleware, roleMiddleware(Role.STUDENT), attendanceController.enterAttendance.bind(attendanceController));

attendanceRouter.get('/:courseId/session/active', authMiddleware, attendanceController.getSession.bind(attendanceController));
attendanceRouter.get('/sessions/:sessionId/records', authMiddleware, roleMiddleware(Role.LECTURER), attendanceController.getRecordsBySession.bind(attendanceController));

export default attendanceRouter;