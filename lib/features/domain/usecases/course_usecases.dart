import '../repositories/course_repository.dart';

class GetCourses {
  final CourseRepository repository;
  GetCourses(this.repository);

  Future<List<Map<String, dynamic>>> call({String? category}) async {
    return await repository.getCourses(category: category);
  }
}

class GetCourseDetail {
  final CourseRepository repository;
  GetCourseDetail(this.repository);

  Future<Map<String, dynamic>?> call(int id) async {
    return await repository.getCourseDetail(id);
  }
}
