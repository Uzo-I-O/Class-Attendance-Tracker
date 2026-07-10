import type { PrismaClient } from "@prisma/client";

export class CourseAttendanceService {
    constructor(private readonly prisma: PrismaClient) {}

    private async verifyOwnership(courseId: string, lecturerId: string) {
        const course = await this.prisma.course.findUnique({
            where: {id: courseId},
            select: {lecturerId: true}
        });

        if (!course) throw new Error('Course not found');
        if (course?.lecturerId !== lecturerId) {
            throw new Error('Unauthorized: You do not own this course');
        }
    }

    async getEnrolledStudents(courseId: string, lecturerId: string) {
        await this.verifyOwnership(courseId, lecturerId);

        const enrollments = await this.prisma.courseEnrollment.findMany({
            where: {courseId},
            include: {
                student: {
                    select: {
                        id: true,
                        name: true,
                        studentId: true,
                        email: true
                    }
                }
            },
        })

        return enrollments.map(e => e.student);
    }

    async getStudentAttendanceStats(courseId: string, studentId: string, lecturerId: string) {
        await this.verifyOwnership(courseId, lecturerId);

        // 1. Fetch all sessions for this course
        const allSessions = await this.prisma.attendanceSession.findMany({
            where: {courseId},
            orderBy: {expiresAt: 'asc'}
        });

        // 2. Fetch all records for this student in this course
        const studentRecords = await this.prisma.attendanceRecord.findMany({
            where: {courseId, studentId}
        });

        let presentCount = 0;
        let flaggedCount =0;
        let absentCount = 0;

        // 3. Map sessions to their status for this specific student
        const sessionBreakdown = allSessions.map(session => {
            const record = studentRecords.find(r => r.sessionId === session.id);

            let status: 'PRESENT' | 'ABSENT' | 'FLAGGED' = 'ABSENT';

            if (record) {
                if (record.flagged) {
                    status = 'FLAGGED';
                    flaggedCount++;
                } else {
                    status = 'PRESENT';
                }
                presentCount++
            } else {
                absentCount++;
            }

            return {
                sessionId: session.id,
                sessionDate: session.expiresAt,
                status,
                distance: record?.distance || null
            };
        });

        return {
            totalSessions: allSessions.length,
            presentCount,
            flaggedCount,
            absentCount,
            sessionBreakdown
        };
    }
}