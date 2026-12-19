import 'package:material_ui/material_ui.dart';

import 'models/course.dart';
import 'widgets/course_card.dart';
import 'widgets/header_banner.dart';

class AcademicDashboardScreen extends StatefulWidget {
  const AcademicDashboardScreen({super.key});

  @override
  State<AcademicDashboardScreen> createState() =>
      _AcademicDashboardScreenState();
}

class _AcademicDashboardScreenState extends State<AcademicDashboardScreen> {
  bool _isDarkMode = false;
  final List<Course> _courses = Course.getSampleCourses();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard Akademik TRPL'),
          actions: [
            // Switch Mode Terang / Gelap
            IconButton(
              icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
              tooltip: 'Ganti Tema',
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
          ],
        ),
        // Implementasi LayoutBuilder sesuai Breakpoint Material 3 (Screenshot 209)
        body: LayoutBuilder(
          builder: (context, constraints) {
            // Breakpoint < 600 dp -> Tampilan HP / Compact (1 Kolom Vertikal)
            if (constraints.maxWidth < 600) {
              return ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  const HeaderBanner(),
                  const SizedBox(height: 16),
                  Text(
                    'Mata Kuliah Semester Ini',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ..._courses.map((course) => CourseCard(course: course)),
                ],
              );
            }
            // Breakpoint >= 600 dp -> Tampilan Tablet/Landscape (2 Kolom / Grid)
            else {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Kolom Kiri: Header Banner
                    const Expanded(
                      flex: 1,
                      child: SingleChildScrollView(child: HeaderBanner()),
                    ),
                    const SizedBox(width: 16),
                    // Kolom Kanan: Grid Kartu Mata Kuliah
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mata Kuliah Semester Ini',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: GridView.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 1.0,
                                  ),
                              itemCount: _courses.length,
                              itemBuilder: (context, index) {
                                return CourseCard(course: _courses[index]);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
