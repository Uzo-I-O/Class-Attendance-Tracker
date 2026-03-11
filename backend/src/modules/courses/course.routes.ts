import { Router } from 'express';
import { authMiddleware } from '../../middlewares/auth.middleware.js';
import { roleMiddleware } from '../../middlewares/role.middleware.js';
import { CourseController } from './course.controller.js';
import { CourseService } from './course.service.js';
import { Role } from '../../../generated/prisma/client.js';
import { prisma } from '../../lib/prisma.js';

const courseRouter = Router();
const courseService =  new CourseService(prisma);
const courseController = new CourseController(courseService);

courseRouter.post('/', 
    authMiddleware, 
    roleMiddleware(Role.LECTURER), 
    courseController.createCourse.bind(courseController)
);

export default courseRouter;