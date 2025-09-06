void main() {
	print('Hello World!');
  List<Object> objs = [];
  List<int> ints = objs.cast<int>();
  print(objs.runtimeType);
  print(ints.runtimeType);
  for(int a in Range(1, 10)) {
    objs.addAll([a, "+"]);
    ints.add(a);
    print("Hello with $objs");
  }
  print("Result: ${objs.whereType<num>().cast<int>().join(' ')}");
  print("Some ints: $ints");
}

class Rangerator extends Iterator<int> {
  Rangerator(int from, this.last) {
    current = from - 1;
  }
  bool moveNext() {current++; return current <= last;}
  final int last;
  int current;
}

class Range extends Iterable<int> {
  Range(int from, int to): iterator = Rangerator(from, to);
  final Rangerator iterator;
}