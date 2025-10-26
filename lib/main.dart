import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const SchoolApp());
}

class SchoolApp extends StatelessWidget {
  const SchoolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Pakistani School App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
      ),
      home: SplashScreen(),
    );
  }
}

// ---------------- Splash Screen ----------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.off(() => ClassesScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.school, size: 100, color: Colors.green),
            SizedBox(height: 20),
            Text('Pakistani School App',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            CircularProgressIndicator(color: Colors.green),
          ],
        ),
      ),
    );
  }
}

// ---------------- Controller ----------------
class SchoolController extends GetxController {
  final classes = [
    {
      'name': 'Class 6',
      'section': 'A',
      'timetable': [
        {'day': 'Monday', 'subject': 'Math'},
        {'day': 'Tuesday', 'subject': 'Urdu'},
        {'day': 'Wednesday', 'subject': 'English'},
        {'day': 'Thursday', 'subject': 'Science'},
        {'day': 'Friday', 'subject': 'Islamiat'},
      ],
      'exam': [
        {'subject': 'Math', 'date': '12 Nov 2025'},
        {'subject': 'Urdu', 'date': '14 Nov 2025'},
        {'subject': 'English', 'date': '16 Nov 2025'},
      ],
    },
    {
      'name': 'Class 7',
      'section': 'B',
      'timetable': [
        {'day': 'Monday', 'subject': 'English'},
        {'day': 'Tuesday', 'subject': 'Math'},
        {'day': 'Wednesday', 'subject': 'Science'},
        {'day': 'Thursday', 'subject': 'Urdu'},
        {'day': 'Friday', 'subject': 'Computer'},
      ],
      'exam': [
        {'subject': 'Science', 'date': '11 Nov 2025'},
        {'subject': 'Math', 'date': '13 Nov 2025'},
        {'subject': 'Computer', 'date': '15 Nov 2025'},
      ],
    },
  ].obs;
}

// ---------------- Classes Screen ----------------
class ClassesScreen extends StatelessWidget {
  final SchoolController controller = Get.put(SchoolController());

  ClassesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('School Classes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => Get.to(() => const AboutScreen()),
          )
        ],
      ),
      body: Obx(
            () => ListView.builder(
          itemCount: controller.classes.length,
          itemBuilder: (context, index) {
            final classData = controller.classes[index];
            return Card(
              margin: const EdgeInsets.all(10),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green.shade100,
                  child: Text(
                    classData['name'].toString().split(' ').last,
                    style: const TextStyle(color: Colors.green),
                  ),
                ),
                title: Text(classData['name']?.toString()??"N/A",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18)),
                subtitle: Text('Section: ${classData['section']}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () => Get.to(() => ClassDetailScreen(classData: classData)),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ---------------- Class Details ----------------
class ClassDetailScreen extends StatelessWidget {
  final Map<String, dynamic> classData;
  const ClassDetailScreen({super.key, required this.classData});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(classData['name']),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Timetable'),
              Tab(text: 'Exam Schedule'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTimetable(classData['timetable']),
            _buildExamSchedule(classData['exam']),
          ],
        ),
      ),
    );
  }

  Widget _buildTimetable(List timetable) {
    return timetable.isEmpty
        ? const Center(child: Text('No Timetable Available'))
        : ListView.builder(
      itemCount: timetable.length,
      itemBuilder: (context, index) {
        final item = timetable[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.schedule, color: Colors.green),
            title: Text(item['day']),
            subtitle: Text(item['subject']),
          ),
        );
      },
    );
  }

  Widget _buildExamSchedule(List exam) {
    return exam.isEmpty
        ? const Center(child: Text('No Exam Schedule Available'))
        : ListView.builder(
      itemCount: exam.length,
      itemBuilder: (context, index) {
        final item = exam[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.event, color: Colors.green),
            title: Text(item['subject']),
            subtitle: Text('Date: ${item['date']}'),
          ),
        );
      },
    );
  }
}

// ---------------- About Page ----------------
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About App')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'Pakistani School App\n\nThis demo Flutter app shows how school data (classes, timetable, and exam schedule) can be managed dynamically using GetX.\n\nDeveloped by: Taiga Satti\nVersion: 1.0.0',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
