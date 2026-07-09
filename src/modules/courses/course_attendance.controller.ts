import type { Request, Response } from "express";
import type { CourseAttendanceService } from "./course_attendance.service.js";

export class CourseAttendanceController{
    constructor(private readonly courseAttendanceService: CourseAttendanceService) {}

    async getCourseStudents(req: Request, res: Response) {
        try {
            const { courseId } = req.params;
            const lecturerId = req.user!.id;

            if (typeof courseId !== "string" || !courseId) return res.status(400).json({message: 'Invalid courseId'});
            const students = await this.courseAttendanceService.getEnrolledStudents(courseId, lecturerId);
            res.status(200).json(students);
        } catch (error: any) {
            const status = error.message.includes('Unauthorized') ? 403 : 400;
            res.status(status).json({ error: error.message })
        }
    }

    async getStudentAttendance(req: Request, res: Response) {
        try {
            const lecturerId = req.user!.id;
            const { courseId, studentId } = req.params;

            if (typeof courseId !== 'string' || !courseId) return res.status(400).json({message: 'Invalid courseId'});
            if (typeof studentId !== 'string' || !studentId) return res.status(400).json({message: 'Invalid studentId'});
            const stats = await this.courseAttendanceService.getStudentAttendanceStats(courseId, studentId, lecturerId);
            res.status(200).json(stats);
        } catch (error: any) {
            const status = error.message.includes('Unauthorized') ? 403 : 400;
            res.status(status).json({ error: error.message })
        }
    }
}