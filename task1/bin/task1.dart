double? safeDivide(double? a, double? b) {
  if (b == null || b == 0) {
    print("Cannot divide by zero!");
    return null;
  }

  return a! / b;
}

void main() {
  print(safeDivide(10, 2));
  safeDivide(8, 0);
  safeDivide(7, null);
}
