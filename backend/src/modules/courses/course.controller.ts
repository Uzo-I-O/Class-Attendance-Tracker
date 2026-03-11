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
}