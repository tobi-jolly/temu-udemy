import 'package:flutter/material.dart';
import '../../models/course.dart';
import '../../utils/open_link_dialog.dart';

class MyCoursesTab extends StatelessWidget {
  final List<Course> myCourses;
  const MyCoursesTab({super.key, required this.myCourses});

  @override
  Widget build(BuildContext context) {
    if (myCourses.isEmpty) {
      return const Center(child: Text('No courses yet. Add some from the Courses tab.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: myCourses.length,
      itemBuilder: (context, index) {
        final c = myCourses[index];
        return Card(
          child: ListTile(
            title: Text(c.title),
            subtitle: Text(c.instructor),
            trailing: const Icon(Icons.play_arrow),
            onTap: () => showOpenLinkDialog(context, c.youtubeUrl),
          ),
        );
      },
    );
  }
}
