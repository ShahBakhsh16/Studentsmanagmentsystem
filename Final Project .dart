import 'dart:io';

class Student {
  int id;
  String name;
  int age;
  String grade;

  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.grade,
  });

  void display() {
    print('ID: $id | Name: $name | Age: $age | Grade: $grade');
  }
}

class StudentManagementSystem {
  final List<Student> _students = [];

  void addStudent() {
    print('Enter Student ID: ');
    int id = int.parse(stdin.readLineSync()!);

    print('Enter Student Name: ');
    String name = stdin.readLineSync()!;

    print('Enter Student Age: ');
    int age = int.parse(stdin.readLineSync()!);

    print('Enter Student Grade: ');
    String grade = stdin.readLineSync()!;

    _students.add(Student(id: id, name: name, age: age, grade: grade));
    print(' Student added successfully.\n');
  }

  void showAllStudents() {
    if (_students.isEmpty) {
      print(' No students found.\n');
      return;
    }

    print('\n All Students:');
    for (var student in _students) {
      student.display();
    }
    print('');
  }

  void searchStudentById() {
    print('Enter Student ID to search: ');
    int id = int.parse(stdin.readLineSync()!);

    var student = _students.firstWhere(
      (s) => s.id == id,
      orElse: () => Student(id: -1, name: '', age: 0, grade: ''),
    );

    if (student.id != -1) {
      print('Student found:');
      student.display();
    } else {
      print('Student with ID $id not found.\n');
    }
  }

  void deleteStudentById() {
    print('Enter Student ID to delete: ');
    int id = int.parse(stdin.readLineSync()!);

    var index = _students.indexWhere((s) => s.id == id);
    if (index != -1) {
      _students.removeAt(index);
      print('Student with ID $id deleted.\n');
    } else {
      print('Student with ID $id not found.\n');
    }
  }
}
