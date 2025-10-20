// Student Management System

import 'dart:io';

class Student {
  String name;
  int rollNo;
  double marks;

  Student(this.name, this.rollNo, this.marks);

  void display() {
    print("Name: $name | Roll No: $rollNo | Marks: $marks");
  }
}

void main() {
  List<Student> students = [];
  while (true) {
    print("\n======Student Managment System======");
    print("1. Add Student");
    print("2. View All Students");
    print("3. Search Student by Roll Number");
    print("4. Show Average Marks");
    print("5. Exit");
    stdout.write("Enter Your Choice: ");
    var choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        addStudents(students);
        break;
      case 2:
        viewStudents(students);
        break;
      case 3:
        searchStudent(students);
        break;
      case 4:
        showAverage(students);
        break;
      case 5:
        print("Good Bye!");
        return;
      default:
        print("Invalid Choice, try again");
    }
  }
}

void addStudents(List<Student> students) {
  stdout.write("Enter Name: ");
  String name = stdin.readLineSync()!;
  stdout.write("Enter Roll No: ");
  int rollNo = int.parse(stdin.readLineSync()!);
  stdout.write("Enter Marks: ");
  double marks = double.parse(stdin.readLineSync()!);

  students.add(Student(name, rollNo, marks));
  print("Student added seccessfully!");
}

void viewStudents(List<Student> students) {
  if (students.isEmpty) {
    print("❌ No Students Avalible");
  } else {
    print("\n---Student list---");
    for (var s in students) {
      s.display();
    }
  }
}

void searchStudent(List<Student> students) {
  stdout.write("Enter Roll No to Search: ");
  int roll = int.parse(stdin.readLineSync()!);
  var found = students.where((s) => s.rollNo == roll);

  if (found.isEmpty) {
    print("❌ Student Not Found");
  } else {
    found.first.display();
  }
}

void showAverage(List<Student> students) {
  if (students.isEmpty) {
    print("❌ No Students To Calculate Average");
  } else {
    double avg =
        students.map((s) => s.marks).reduce((a, b) => a + b) / students.length;
    print("Average Marks: ${avg.toStringAsFixed(2)}");
  }
}
