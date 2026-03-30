export interface CreateCourseInput {
  courseCode: string;
  courseName: string;
}

export interface CourseDTO {
  id: string;
  courseName: string;
  courseCode: string;
  lecturerId: string;
}

export interface EnrollmentDTO {
  courseId: string;
  studentId: string;
  enrolledAt: Date;
}