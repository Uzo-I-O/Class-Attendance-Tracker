import type { CourseService } from "./course.service.js";
import type { Request, Response } from 'express';


export class CourseController {
    constructor(private readonly courseService: CourseService) {}

    async createCourse(req: Request, res: Response) {
        try {
            const lecturerId = req.user!.id;
            const data = req.body;
            const result = await this.courseService.createCourse(lecturerId, data);
            res.status(201).json(result);
        } catch (error: any) {
            if (error.status) {
                res.status(error.status).json({ error: error.message });
            } else {
                res.status(400).json({ error: error.message || 'Bad request' });
            }
        }
    }

    async getAllCourses(req: Request, res: Response) {
        const courses = await this.courseService.getAllCourses();
        res.status(200).json(courses);
    }

    async getStudentCourses(req: Request, res: Response) {
        const studentId = req.user!.id;
        const enrollments = await this.courseService.getStudentCourses(studentId);
        res.status(200).json(enrollments);
    }

    async enrollCourse(req: Request, res: Response) {
        if (req.user?.role !== "STUDENT") {
            res.status(403).json({message: "Only students can enroll"});
        }
        const {courseId} = req.body;
        const enroll = await this.courseService.enrollStudent(req.user!.id, courseId);
        res.status(201).json(enroll);
    }

    async withdrawCourse(req: Request, res: Response) {
        const studentId = req.user!.id;
        const {courseId} = req.params;
        if (typeof courseId !== "string" || !courseId) return res.status(400).json({ message: "Invalid courseId" });
        await this.courseService.withdrawStudent(studentId, courseId);
        res.status(204).send();
    }

    async deleteCourse(req: Request, res: Response) {
        try {
            const lecturerId = req.user!.id;
            const { courseId } = req.params;
            if (typeof courseId !== "string" || !courseId) return res.status(400).json({ message: "Invalid courseId"});
            await this.courseService.deleteCourse(courseId, lecturerId);
            res.status(204).send(); // 204 No Content is standard for successful deletion
        } catch (error: any) {
            res.status(error.message.includes('Unauthorized') ? 403 : 400).json({error: error.message});
        }
    }

    async getOwnedCourses(req: Request, res: Response) {
        const lecturerId = req.user!.id;
        const courses = await this.courseService.getLecturerCourses(lecturerId);
        res.status(200).json(courses);
    }

    async getCourseSessions(req: Request, res: Response) {
        const lecturerId = req.user!.id;
        const {courseId} = req.params;
        if (typeof courseId !== "string" || !courseId) return res.status(400).json({ message: "Invalid courseId" });
        const sessions = await this.courseService.getSessionsByCourse(courseId, lecturerId);
        res.status(200).json(sessions);
    }
}