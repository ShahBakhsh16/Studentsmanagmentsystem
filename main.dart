import 'dart:io';

import 'Final Project .dart';

void main() {
  final showList = StudentManagementSystem();
  while (true) {
    print('===Student Management System===');
    print('1. Add Student');
    print('2. View All Students');
    print('3. Search Student by ID');
    print('4. Delete Student by ID');
    print('5. Exit');
    print('Choose any one option: ');

    String? selectName = stdin.readLineSync();
    switch (selectName) {
      case '1':
        showList.addStudent();
        break;
      case '2':
        showList.showAllStudents();
        break;
      case '3':
        showList.searchStudentById();
        break;
      case '4':
        showList.deleteStudentById();
        break;
      case '5':
        print('Goodbye');
        return;
      default:
        print('Invalid option. Try again.\n');
    }
  }
}
