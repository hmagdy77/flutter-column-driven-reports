import 'column_def.dart';

/// What the user changed for one column. Null means "as the code says".
class ColumnChoice {
  const ColumnChoice({this.onScreen, this.inOutput, this.flex});

  final bool? onScreen;
  final bool? inOutput;
  final int? flex;

  ColumnChoice merge({bool? onScreen, bool? inOutput, int? flex}) =>
      ColumnChoice(
        onScreen: onScreen ?? this.onScreen,
        inOutput: inOutput ?? this.inOutput,
        flex: flex ?? this.flex,
      );
}

/// The code's columns with the user's choices on top. Immutable and injected,
/// so tests need no global storage.
class ColumnLayout<T> {
  const ColumnLayout(this.columns, [this.choices = const {}]);

  final List<ColumnDef<T>> columns;
  final Map<String, ColumnChoice> choices;

  bool isOnScreen(ColumnDef<T> c) => choices[c.id]?.onScreen ?? c.onScreen;
  bool isInOutput(ColumnDef<T> c) => choices[c.id]?.inOutput ?? c.inOutput;
  int flexOf(ColumnDef<T> c) => (choices[c.id]?.flex ?? c.flex).clamp(1, 99);

  List<ColumnDef<T>> get screenColumns => columns.where(isOnScreen).toList();

  /// The one rule for CSV, PDF and any output added later.
  List<ColumnDef<T>> get outputColumns => columns.where(isInOutput).toList();

  ColumnLayout<T> change(
    ColumnDef<T> c, {
    bool? onScreen,
    bool? inOutput,
    int? flex,
  }) => ColumnLayout(columns, {
    ...choices,
    c.id: (choices[c.id] ?? const ColumnChoice()).merge(
      onScreen: onScreen,
      inOutput: inOutput,
      flex: flex,
    ),
  });
}
