import type { PrismaClient } from "@prisma/client/extension";
import { generatePin } from "../../utils/pin.js";
import { calculateDistance } from "../../utils/distance.js";

type CreateAttendanceSessionInput = {
    courseId: string;
    latitude: number;
    longitude: number;
    durationMinutes: number
}

type MarkAttendanceInput = {
    courseId: string;
    pin: string;
    latitude: number;
    longitude: number;
}

const allowedRadius = 100; // maximum allowed distance in meters

export class AttendanceService {
  constructor(private readonly prisma: PrismaClient) {};

  async createSession(lecturerId: string, input: CreateAttendanceSessionInput) {
    const { courseId, latitude, longitude, durationMinutes } = input;

    const courseExists = await this.prisma.course.findFirst({ where: { courseId: courseId}});
    if (!courseExists) {
        throw new Error('Course not found');
    };
    if (courseExists.lecturerId !== lecturerId) {
        throw new Error('Unauthorized: You are not the lecturer for this course');
    };

    const isActive = await this.prisma.attendanceSession.findFirst({
        where: {
            courseId: courseId,
            lecturerId: lecturerId
        }
    });
    if (isActive) {
        if (isActive.expiresAt > new Date()) {
            throw new Error('An active attendance session already exists for this course');
        }

        if (isActive.latitude === null || isActive.longitude === null) {
            throw new Error("We're having issues getting your location data");
        }
    }

    const now = new Date();
    const expiresAt = new Date (now.getTime() + durationMinutes * 60000);


    const createPin = generatePin();

    const session = await this.prisma.attendanceSession.create({
        data: {
            courseId,
            lecturerId,
            latitude,
            longitude,
            pin: createPin,
            expiresAt: expiresAt,
            isActive: true
        }
    });

    return {
        id: session.id,
        courseId: session.courseId,
        pin: session.pin,
        expiresAt: session.expiresAt
    };
  }

  async markAttendance(studentId: string, input: MarkAttendanceInput) {
    const { courseId, pin, latitude, longitude } = input;

    const session = await this.prisma.attendanceSession.findFirst({
        where: { courseId, expiresAt: { gt : new Date()}}
    })

    if (!session) {
        throw new Error('No active attendance session found for this course');
    }

    const isPinValid = session.pin === pin;
    if (!isPinValid) {
        throw new Error('Invalid Pin');
    }

    const isDuplicate = await this.prisma.attendanceRecord.findFirst({
        where: { studentId, sessionId: session.id }
    });

    if (isDuplicate) {
        throw new Error('Attendance already marked for this session');
    }

    const distance = calculateDistance(session.latitude, session.longitude, latitude, longitude);

    const flagged = distance > allowedRadius;

    const makeAttendanceRecord = await this.prisma.attendanceRecord.create({
        data: {
            courseId,
            studentId,
            sessionId: session.id,
            flagged,
            distance
        }
    });

    return {
        id: makeAttendanceRecord.id,
        distance: makeAttendanceRecord.distance,
        flagged: makeAttendanceRecord.flagged,
        message: 'Attendance marked successfully'
    }
  };

  async getActiveSession(courseId: string) {
    const session = await this.prisma.attendanceSession.findFirst({
        where: { courseId, expiresAt: { gt : new Date()}}
    });

    if (!session) {
        throw new Error('No active attendance session found for this course');
    }
    return session;
  }
}