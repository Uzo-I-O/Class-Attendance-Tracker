import { PrismaClient } from '@prisma/client';
import type { CourseDTO, CreateCourseInput, EnrollmentDTO } from './course.types.js';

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

  async getAllCourses(): Promise<CourseDTO[]> {
    const courses = await this.prisma.course.findMany({ include: {lecturer: true}});

    return courses.map(c => ({
      id: c.id,
      courseCode: c.courseCode,
      courseName: c.courseName,
      lecturerId: c.lecturerId
    }));
  }

  async getStudentCourses(studentId: string): Promise<CourseDTO[]> {
    const enrollments = await this.prisma.courseEnrollment.findMany({where: {studentId}, include: {course: {include: {lecturer: true}}}})

    return enrollments.map(e => ({
      id: e.course.id,
      courseName: e.course.courseName,
      courseCode: e.course.courseCode,
      lecturerId: e.course.lecturerId
    }))
  }

  async enrollStudent(studentId: string, courseId: string): Promise<EnrollmentDTO> {
    const enrollmentExists = await this.prisma.courseEnrollment.findUnique({where: {courseId_studentId: {courseId, studentId}}});

    if (enrollmentExists) {
      throw new Error('Already enrolled in this course');
    }

    const enrollment = await this.prisma.courseEnrollment.create({data: {studentId, courseId}});

    return {
      courseId: enrollment.courseId,
      studentId: enrollment.studentId,
      enrolledAt: enrollment.createdAt
    }
  }

  async withdrawStudent(studentId: string, courseId: string): Promise<void> {
      await this.prisma.courseEnrollment.delete({where: {courseId_studentId: {courseId, studentId}}});
  }
}