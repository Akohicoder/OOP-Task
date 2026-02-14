class Student {
  
  String _name;
  int _id;

  
  Student(this._name, this._id);

 
  String get name => _name;
  int get id => _id;
}

class Course {
  String courseName;
  List<Student> students = [];

  
  Course(this.courseName);

  
  void addStudent(Student student) {
    
    for (var s in students) {
      if (s.id == student.id) {
        print("Student already exists!");
        return;
      }
    }
    students.add(student);
    print("Student added successfully");
  }

  void printStudents() {
    print("Students in $courseName:");
    for (var s in students) {
      print("Name: ${s.name}, ID: ${s.id}");
    }
  }
}

void main() {
  Student s1 = Student("Ahmed", 1);
  Student s2 = Student("Ali", 2);

  Course course = Course("Dart");

  course.addStudent(s1);
  course.addStudent(s2);
  course.addStudent(s1); // duplicate test

  course.printStudents();
}
