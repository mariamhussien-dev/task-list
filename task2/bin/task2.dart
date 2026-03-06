import 'dart:io';

void main() {

  Map<String, double> students = {};

  while (true) {

    print("Enter student name (or 'done' to finish):");
    String? name = stdin.readLineSync();

    if (name == "done") {
      break;
    }

    print("Enter $name's grade:");

    try {

      double grade = double.parse(stdin.readLineSync()!);

      if (grade < 0) {
        print("Invalid grade!");
        continue;
      }

      students[name!] = grade;

    } catch (e) {
      print("Please enter a valid number.");
    }
  }

  Set<double> grades = students.values.toSet();

  double highest = grades.reduce((a, b) => a > b ? a : b);
  double lowest = grades.reduce((a, b) => a < b ? a : b);

  double sum = 0;

  for (var grade in students.values) {
    sum += grade;
  }

  double average = sum / students.length;

  print("\nResults:");

  students.forEach((name, grade) {
    if (grade == highest) {
      print("Highest Grade: $grade ($name)");
    }
  });

  students.forEach((name, grade) {
    if (grade == lowest) {
      print("Lowest Grade: $grade ($name)");
    }
  });

  print("Average Grade: ${average.toStringAsFixed(1)}");

  var sorted = students.entries.toList();
  sorted.sort((a, b) => b.value.compareTo(a.value));

  print("Sorted Grades (High to Low): {");

  for (var s in sorted) {
    print("${s.key} (${s.value})");
  }

  print("}");

  print("Above Average Students:");

  for (var s in sorted) {
    if (s.value > average) {
      print(s.key);
    }
  }
}