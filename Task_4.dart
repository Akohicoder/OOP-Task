class Employee {
  String name;
  double baseSalary;

  Employee(this.name, this.baseSalary);

  double calculateSalary() {
    return baseSalary;
  }

  @override
  String toString() {
    return "Employee: $name";
  }
}

class FullTimeEmployee extends Employee {
  FullTimeEmployee(String name, double salary)
      : super(name, salary);

  @override
  double calculateSalary() {
    return baseSalary + 1000;
  }
}

class PartTimeEmployee extends Employee {
  PartTimeEmployee(String name, double salary)
      : super(name, salary);

  @override
  double calculateSalary() {
    return baseSalary;
  }
}

void main() {
  List<Employee> employees = [
    FullTimeEmployee("Ahmed", 5000),
    PartTimeEmployee("Ali", 3000)
  ];

  for (var emp in employees) {
    print("${emp.name} Salary: ${emp.calculateSalary()}");
  }
}
