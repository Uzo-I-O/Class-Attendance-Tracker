import express from 'express';
import cors from 'cors';
import authRouter from './modules/auth/auth.routes.js';
import courseRouter from './modules/courses/course.routes.js';
import attendanceRouter from './modules/attendance/attendance.routes.js';
// ... other imports

const app = express();

//AI is making me add this line
app.use(cors({origin:['http://localhost:62245'], credentials: true}));

app.use(express.json());

// Register auth routes
app.use('/auth', authRouter);
app.use('/courses', courseRouter);
app.use('/attendance', attendanceRouter);
// ... other route registrations

// Export or listen
export default app;
