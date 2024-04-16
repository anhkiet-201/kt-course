
  /// Interleaves the given element between each element of the iterable.
  ///
  /// For example:
  ///
  /// ```
  /// [1, 2, 3].interleavedInsert(0) == [1, 0, 2, 0, 3]
  /// ```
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
