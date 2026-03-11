import { PrismaClient } from '@prisma/client';
import type { CreateCourseInput } from './course.types.js';

export class CourseService {
//   private prisma: PrismaClient;

  constructor(private readonly prisma: PrismaClient) {
    this.prisma = new PrismaClient(undefined as any);
  }

  async createCourse(lecturerId: string, data: CreateCourseInput) {
    const { courseCode, courseName } = data;
    
    const existingCourse = await this.prisma.course.findFirst({
      where: { courseCode, lecturerId }
    });
    if (existingCourse) {
      throw new Error(`${courseCode} already exists for ${lecturerId}`);
    }

    const course = await this.prisma.course.create({
        data: { courseCode, courseName, lecturerId}
    });
    return {
        id: course.id,
        courseCode: course.courseCode,
        courseName: course.courseName,
    };
  }
}