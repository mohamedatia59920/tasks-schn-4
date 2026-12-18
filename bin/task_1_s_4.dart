
void main(){

  List<int> numbers = [12, 65, 3, 88, 45, 70, 21, 9, 50, 100];

  List<int> evenNumbers = numbers.where((n) => n % 2 == 0).toList();
  List<int> oddNumbers = numbers.where((n) => n % 2 != 0).toList();

  int maxNum = numbers.reduce((a, b) => a > b ? a : b);
  int minNum = numbers.reduce((a, b) => a < b ? a : b);

  int sum = numbers.reduce((a, b) => a + b);
  double average = sum / numbers.length;

  int greaterThan50Count = numbers.where((n) => n > 50).length;

  print('Numbers: $numbers');
  print('Even numbers: $evenNumbers');
  print('Odd numbers: $oddNumbers');
  print('Largest number: $maxNum');
  print('Smallest number: $minNum');
  print('Sum: $sum');
  print('Average: $average');
  print('Count > 50: $greaterThan50Count');
}
