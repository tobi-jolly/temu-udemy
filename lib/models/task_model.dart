class Course {
  final String id;
  final String title;
  final String instructor;
  final String youtubeUrl;
  final String description;

  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.youtubeUrl,
    this.description = '',
  });
}
