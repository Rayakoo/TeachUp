abstract class CourseRepository {
  Future<List<Map<String, dynamic>>> getCourses({String? category});
  Future<Map<String, dynamic>?> getCourseDetail(int id);
}
