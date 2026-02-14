abstract class Shape {
  double area();
  double perimeter();
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double area() {
    return width * height;
  }

  @override
  double perimeter() {
    return 2 * (width + height);
  }
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double area() {
    return 3.14 * radius * radius;
  }

  @override
  double perimeter() {
    return 2 * 3.14 * radius;
  }
}

void main() {
  List<Shape> shapes = [
    Rectangle(5, 4),
    Circle(3)
  ];

  for (var shape in shapes) {
    print("Area: ${shape.area()}");
    print("Perimeter: ${shape.perimeter()}");
  }
}
