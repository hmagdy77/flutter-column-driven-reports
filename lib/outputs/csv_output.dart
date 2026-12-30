import '../report/column_layout.dart';

/// Numbers are written bare so a spreadsheet can add them up; text is quoted
/// when needed and never allowed to start a formula.
String toCsv<T>(ColumnLayout<T> layout, List<T> rows) {
  final columns = layout.outputColumns;
  return [
    columns.map((c) => _text(c.title)).join(','),
    for (final row in rows)
      columns
          .map((c) => c.value(row) is num ? c.text(row) : _text(c.text(row)))
          .join(','),
  ].join('\r\n');
}

String _text(String value) {
  final safe = value.startsWith(RegExp(r'[=+\-@\t\r]')) ? "'$value" : value;
  return safe.contains(RegExp('[",\r\n]'))
      ? '"${safe.replaceAll('"', '""')}"'
      : safe;
}
