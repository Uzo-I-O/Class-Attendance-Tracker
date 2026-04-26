import { PrismaClient } from '@prisma/client';
import type { CourseDTO, CreateCourseInput, EnrollmentDTO } from './course.types.js';

export class CourseService {
//   private prisma: PrismaClient;

  constructor(private readonly prisma: PrismaClient) {
    // this.prisma = new PrismaClient(undefined as any);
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
        data: { courseCode, courseName, lecturerId},
        include: {
          lecturer: {
            select: {name: true}
          }
        }
    });
    return {
        id: course.id,
        courseCode: course.courseCode,
        courseName: course.courseName,
        lecturerId: course.lecturerId, // This is recently added
        lecturerName: course.lecturer.name
    };
  }

  async getLecturerCourses(lecturerId: string) {
    return await this.prisma.course.findMany({
      where: {lecturerId},
      select: {
        id: true,
        courseCode: true,
        courseName: true,
        lecturerId: true,
        _count: {
          select: {enrollment: true}
        }
      },
      orderBy: {courseName: 'asc'}
    })
  }

  async getSessionsByCourse(courseId: string, lecturerId: string) {
    // We include lecturerId to ensure a lecturer can't peek at another's sessions
    return await this.prisma.attendanceSession.findMany({
      where: {courseId, lecturerId},
      select: {
        id: true,
        courseId: true,
        pin: true,
        expiresAt: true,
        isActive: true,
        latitude: true,
        longitude: true
      },
      orderBy: {expiresAt: 'desc'}
    })
  }

  async getAllCourses(): Promise<CourseDTO[]> {
    const courses = await this.prisma.course.findMany({ include: {lecturer: {select: {name: true, staffId: true}}}});

    return courses.map(c => ({
      id: c.id,
      courseCode: c.courseCode,
      courseName: c.courseName,
      lecturerId: c.lecturerId,
      lecturerName: c.lecturer.name,
      lecturerStaffId: c.lecturer.staffId
    }));
  }

  async getStudentCourses(studentId: string): Promise<CourseDTO[]> {
    const enrollments = await this.prisma.courseEnrollment.findMany({where: {studentId}, include: {course: {include: {lecturer: {select: { name: true }}}}}})

    return enrollments.map(e => ({
      id: e.course.id,
      courseName: e.course.courseName,
      courseCode: e.course.courseCode,
      lecturerId: e.course.lecturerId,
      lecturerName: e.course.lecturer.name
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

  async deleteCourse(courseId: string, lecturerId: string) {
    // 1. Verify ownership first
    const course = await this.prisma.course.findUnique({
      where: {id: courseId},
      select: {lecturerId: true}
    });

    if (!course) throw new Error('Course not found');
    if (course.lecturerId !== lecturerId) {
      throw new Error("Unauthorized: You do not own this course");
    }

    // 2. Perform deletion in a transaction to handle foreign key constraints
    return await this.prisma.$transaction(async (tx) => {
      // A. Delete Attendance Records first (they depend on Sessions)
      await tx.attendanceRecord.deleteMany({where: {courseId: courseId}})

      // B. Delete Attendance Sessions
      await tx.attendanceSession.deleteMany({where: {courseId: courseId}})

      // C. Delete Course Enrollments
      await tx.courseEnrollment.deleteMany({where: {courseId: courseId}})

      // D. Finally, delete the Course
      await tx.course.delete({where: {id: courseId}})
    })
  }
}