
extension IterableExtension<T> on Iterable<T> {
  Iterable<T> interleavedInsert(T element) {
    final maxLength = (length * 2) - 1;
    return List<T>.generate(maxLength, (index) {
      if (((index % 2) != 0) && (index != maxLength - 1)) {
        return element;
      } else {
        return elementAt(index - index ~/ 2);
      }
    });
  }
}
