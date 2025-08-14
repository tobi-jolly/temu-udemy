import 'package:flutter/material.dart';
import '../models/course.dart';
import 'tabs/dashboard_tab.dart';
import 'tabs/course_screen.dart';
import 'tabs/my_courses_tab.dart';
import 'tabs/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final void Function(bool) onToggleTheme;
  final VoidCallback onLogout;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onLogout,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final List<Course> _myCourses = [];

  final List<Course> _allCourses = const [
    Course(
      id: '1',
      title: 'Flutter for Beginners',
      instructor: 'Flutter Mapp',
      youtubeUrl: 'https://youtu.be/CD1Y2DmL5JM?si=PaFy1I2_grpvj3bS',
      description: 'Learn Flutter from scratch with widgets, layouts, and state.',
    ),
    Course(
      id: '2',
      title: 'Dart Programming Tutorial',
      instructor: 'Rivaan Ranawat',
      youtubeUrl: 'https://youtu.be/CzRQ9mnmh44?si=dJZeTEW7vIigPf2d',
      description: 'Master Dart language essentials for Flutter development.',
    ),
    Course(
      id: '3',
      title: 'C++ Programming Basics',
      instructor: 'Bro code',
      youtubeUrl: 'https://youtu.be/-TkoO8Z07hI?si=cprFMLqKZfxcaf4i',
      description: 'Learn c++ essentials to become successful!.',
    ),
    Course(
      id: '4',
      title: 'Python Programming for Beginners',
      instructor: 'Programming with Mosh',
      youtubeUrl: 'https://youtu.be/1u6n2d3b5e8?si=9aF7g8h9i0j1k2l3',
      description: 'Get started with Python programming and data science.',
    ),
    Course(
      id: '5',
      title: 'Web Development Bootcamp',
      instructor: 'freeCodeCamp.org',
      youtubeUrl: 'https://youtu.be/zJSY8tbf_ys?si=PNCyCR51K45OeIdM',
      description: 'Learn HTML, CSS, and JavaScript to build modern websites.',
    ),
  ];

  void _addToMyCourses(Course c) {
    if (_myCourses.any((e) => e.id == c.id)) return;
    setState(() => _myCourses.add(c));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "${c.title}" to My Courses')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      DashboardTab(onGoToCourses: () => setState(() => _index = 1)),
      CourseScreen(
          allCourses: _allCourses,
          myCourses: _myCourses,
          onAddToMyCourses: _addToMyCourses),
      MyCoursesTab(myCourses: _myCourses),
      ProfileTab(
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onLogout: widget.onLogout,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Temu Udemy'),
        elevation: 6,
        backgroundColor: widget.isDarkMode ? Colors.black87 : Colors.blueAccent,
      ),
      body: tabs[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.play_circle_outline),
              selectedIcon: Icon(Icons.play_circle),
              label: 'Courses'),
          NavigationDestination(
              icon: Icon(Icons.library_books_outlined),
              selectedIcon: Icon(Icons.library_books),
              label: 'My Courses'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }
}
