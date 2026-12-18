void main() {
  List<int> numbers = [12, 65, 3, 88, 20, 70, 9, 25, 100];
  print('Numbers: $numbers');
  print('Sum: ${calculateSum(numbers)}');
  print('Average: ${calculateAverage(numbers)}');
  print('Largest: ${findLargest(numbers)}');
  print('Even count: ${countEvenNumbers(numbers)}');
  print('Greater than 20: ${getNumbersGreaterThan20(numbers)}');
}
int calculateSum(List<int> list) {
  int sum = 0;
  for (int num in list) {
    sum += num;
  }
  return sum;
}
double calculateAverage(List<int> list) {
  if (list.isEmpty) return 0.0;
  return calculateSum(list) / list.length;
}
int findLargest(List<int> list) {
  int maxNum = list[0];
  for (int num in list) {
    if (num > maxNum) {
      maxNum = num;
    }
  }
  return maxNum;
}
int countEvenNumbers(List<int> list) {
  int count = 0;
  for (int num in list) {
    if (num % 2 == 0) {
      count++;
    }
  }
  return count;
}
List<int> getNumbersGreaterThan20(List<int> list) {
  List<int> result = [];
  for (int num in list) {
    if (num > 20) {
      result.add(num);
    }
  }
  return result;
}