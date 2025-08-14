import 'package:flutter/material.dart';
import '../models/course.dart';
import 'package:url_launcher/url_launcher.dart';

class CourseScreen extends StatelessWidget {
  final List<Course> allCourses;
  final List<Course> myCourses;
  final Function(Course) onAddToMyCourses;

  const CourseScreen({
    super.key,
    required this.allCourses,
    required this.myCourses,
    required this.onAddToMyCourses,
  });

  Future<void> _openCourse(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: allCourses.length,
      itemBuilder: (context, index) {
        final course = allCourses[index];
        return Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 8,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shadowColor: Colors.black26,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(course.title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('Instructor: ${course.instructor}',
                    style: TextStyle(
                        color: Colors.grey[700], fontWeight: FontWeight.w500)),
                const SizedBox(height: 12),
                Text(course.description),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                        backgroundColor: Colors.blueAccent,
                      ),
                      onPressed: () => onAddToMyCourses(course),
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                        backgroundColor: Colors.redAccent,
                      ),
                      onPressed: () => _openCourse(course.youtubeUrl),
                      icon: const Icon(Icons.play_circle),
                      label: const Text('Open'),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
