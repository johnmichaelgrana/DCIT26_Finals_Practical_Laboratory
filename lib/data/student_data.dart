// Fictional sample identity, preserved verbatim from the Midterm profile.
class StudentData {
  StudentData._();

  static const String name = 'Juan Dela Cruz';
  static const String age = '21 years old';
  static const String course = 'BSCS / 3rd Year / Section 1';
  static const String about =
      'A Computer Science student interested in application development.';
  static const String achievements =
      'Academic and programming project accomplishments.';
  static const String skills =
      'Dart, Flutter, programming, communication and teamwork.';

  static String get firstName => name.split(' ').first;
}
