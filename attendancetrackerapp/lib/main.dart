import 'package:attendancetrackerapp/app.dart';
import 'package:attendancetrackerapp/core/api/api_client.dart';
import 'package:attendancetrackerapp/core/services/location_service.dart';
import 'package:attendancetrackerapp/features/attendance/attendanceRecords_provider.dart';
import 'package:attendancetrackerapp/features/attendance/attendance_api.dart';
import 'package:attendancetrackerapp/features/attendance/coursestudents_provider.dart';
import 'package:attendancetrackerapp/features/attendance/student_attendance_api.dart';
import 'package:attendancetrackerapp/features/attendance/student_attendance_provider.dart';
import 'package:attendancetrackerapp/features/auth/auth_api.dart';
import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:attendancetrackerapp/features/auth/auth_storage.dart';
import 'package:attendancetrackerapp/features/course/course_api.dart';
import 'package:attendancetrackerapp/features/course/course_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/attendanceSessions_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/lecturer_courses_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  // Required for accessing storage/plugins before runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependencies
  // 1. Initialize Core Services
  final apiClient = ApiClient();
  final authStorage = AuthStorage();
  final locationService = LocationService();

  // 2. Initialize APIs
  final authApi = AuthApi(apiClient);
  final courseApi = CourseApi(apiClient);
  final studentAttendanceApi = StudentAttendanceApi(apiClient);
  final attendanceApi = AttendanceApi(apiClient);

  // 3. Initialize AuthProvider & Restore Session
  final authProvider = AuthProvider(apiClient: apiClient, authApi: authApi, authStorage: authStorage);

  // Restore the session immediately
  await authProvider.restoreSession();

  runApp(
    MultiProvider(
      providers: [
        // --- LAYER 1: DATA SERVICES (Stateless) ---
        // Make apiClient available to other providers via context
        Provider<ApiClient>.value(value: apiClient),
        Provider<LocationService>.value(value: locationService,),
        Provider<CourseApi>.value(value: courseApi,),
        Provider<StudentAttendanceApi>.value(value: studentAttendanceApi,),
        Provider<AttendanceApi>.value(value: attendanceApi),

        // --- LAYER 2: AUTH STATE (The Root of other states) ---
        // Provide the already-initialized authProvider
        ChangeNotifierProvider<AuthProvider>.value(value: authProvider),

        // Add the CourseProvider
        // CourseProvider needs AuthProvider to handle auto-reset on logout
        ChangeNotifierProxyProvider<AuthProvider, CourseProvider>(
          create: (context) => CourseProvider(
            courseApi: courseApi,  //Former AI gave me this: CourseApi(context.read<ApiClient>()), 
            authProvider: authProvider), //context.read<AuthProvider>()), 
          update: (context, auth, previous) => CourseProvider(courseApi: courseApi, authProvider: auth)
          // {
          //   // This ensures that if AuthProvider changes (login/logout), 
          //   // CourseProvider gets the updated auth reference.
          //   return CourseProvider(courseApi: CourseApi(context.read<ApiClient>()), authProvider: auth);
          // }
        ),

        // Lecturer Dashboard Providers
        ChangeNotifierProvider(
          create: (context) => LecturerCoursesProvider(courseApi)
        ),

        ChangeNotifierProvider(
          create: (context) => AttendanceSessionsProvider(courseApi, locationService)
        ),

        // Student Attendance Interaction Provider
        ChangeNotifierProvider(
          create: (context) => StudentAttendanceProvider(attendanceApi: studentAttendanceApi, locationService: locationService)
        ),

        ChangeNotifierProvider(
          create: (context) => AttendanceRecordsProvider(attendanceApi)
        ),

        ChangeNotifierProvider(
          create: (context) => CourseStudentsProvider(attendanceApi)
        )
      ],
      child: const MainApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
