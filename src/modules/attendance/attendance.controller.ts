import type { AttendanceService } from "./attendance.service.js";
import type { Request, Response } from 'express';


export class AttendanceController {
    constructor(private readonly attendanceService: AttendanceService) {}

    async makeSession(req: Request, res: Response) {
        try{
            const lecturerId = req.user!.id;
            const data = req.body;
            const result = await this.attendanceService.createSession(lecturerId, data);
            res.status(201).json(result);
        } catch (error: any) {
            res.status(400).json({error: error.message});
        }
    }

    async enterAttendance(req: Request, res: Response) {
        try {
            const studentId = req.user!.id;
            const data = req.body;
            const result = await this.attendanceService.markAttendance(studentId, data);
            res.status(201).json(result)
        }  catch (error: any) {
            res.status(400).json({ error: error.message });
        };
    }

    async getSession(req: Request, res: Response) {
        try {
            const courseId = req.params.courseId as string;
            const result = await this.attendanceService.getActiveSession(courseId);
            res.status(200).json(result);
        } catch (error: any) {
            res.status(400).json({error: error.message});
        }
    }

    async getRecordsBySession(req: Request, res: Response) {
        try {
            const lecturerId = req.user!.id;
            const { sessionId } = req.params;
            if (typeof sessionId !== "string" || !sessionId) return res.status(400).json({ message: "Invalid sessionId" });
            const result = await this.attendanceService.getSessionRecords(lecturerId, sessionId);
            res.status(200).json(result)
        } catch (error: any) {
            // Return 403 for unauthorized, 400 for other errors
            const status = error.message.includes('Unauthorized') ? 403 : 400;
            res.status(status).json({error: error.message});
        }
    }
}
