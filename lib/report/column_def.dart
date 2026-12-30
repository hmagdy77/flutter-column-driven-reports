/// One column of a report over rows of type [T], described once.
/// Pure Dart: every output (screen, CSV, PDF) reads this and nothing else.
class ColumnDef<T> {
  const ColumnDef({
    required this.id,
    required this.title,
    required this.value,
    this.flex = 1,
    this.onScreen = true,
    this.inOutput = true,
  });

  /// Stable key under which the user's choices are saved. Never rename it.
  final String id;
  final String title;

  /// A [num] stays a number in every output; anything else is text.
  final Object Function(T row) value;

  /// Share of the table width, on screen and on paper.
  final int flex;

  /// Defaults for the two independent switches.
  final bool onScreen;
  final bool inOutput;

  String text(T row) {
    final v = value(row);
    return v is double ? v.toStringAsFixed(2) : '$v';
  }
}
