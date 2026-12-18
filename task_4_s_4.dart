void main() {
  List<String> words = [
    'dart',
    'flutter',
    'dart',
    'code',
    'dart',
    'flutter',
    'ui',
  ];
  Map<String, int> counts = {};
  for (String word in words) {
    counts[word] = (counts[word] ?? 0) + 1;
  }
  String mostRepeatedWord = '';
  int maxCount = 0;

  counts.forEach((word, count) {
    if (count > maxCount) {
      maxCount = count;
      mostRepeatedWord = word;
    }
  });
  int uniqueWordsCount = counts.length;
  print('Word counts: $counts');
  print('Unique words: ${counts.keys.toList()}');
  print('Total unique words: $uniqueWordsCount');
  print('Most repeated word: $mostRepeatedWord ($maxCount times)');
}