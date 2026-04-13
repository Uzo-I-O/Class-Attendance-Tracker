import { Router } from 'express';
import { authMiddleware } from '../../middlewares/auth.middleware.js';
import { roleMiddleware } from '../../middlewares/role.middleware.js';
import { CourseController } from './course.controller.js';
import { CourseService } from './course.service.js';
import { Role } from '@prisma/client';
import { prisma } from '../../lib/prisma.js';

const courseRouter = Router();
const courseService =  new CourseService(prisma);
const courseController = new CourseController(courseService);

courseRouter.post('/', 
    authMiddleware, 
    roleMiddleware(Role.LECTURER), 
    courseController.createCourse.bind(courseController)
);
courseRouter.get('/myCourses', authMiddleware, roleMiddleware(Role.LECTURER), courseController.getOwnedCourses.bind(courseController));
courseRouter.get('/:courseId/sessions', authMiddleware, roleMiddleware(Role.LECTURER), courseController.getCourseSessions.bind(courseController));

courseRouter.get('/all', authMiddleware, courseController.getAllCourses.bind(courseController));
courseRouter.get('/enrolled', authMiddleware, roleMiddleware(Role.STUDENT), courseController.getStudentCourses.bind(courseController));
courseRouter.post('/enroll', authMiddleware, roleMiddleware(Role.STUDENT), courseController.enrollCourse.bind(courseController));
courseRouter.delete('/:courseId/enroll', authMiddleware, roleMiddleware(Role.STUDENT), courseController.withdrawCourse.bind(courseController));

export default courseRouter;