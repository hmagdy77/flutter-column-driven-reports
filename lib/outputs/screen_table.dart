import 'package:flutter/material.dart';

import '../report/column_layout.dart';

class ScreenTable<T> extends StatelessWidget {
  const ScreenTable({super.key, required this.layout, required this.rows});

  final ColumnLayout<T> layout;
  final List<T> rows;

  @override
  Widget build(BuildContext context) {
    final columns = layout.screenColumns;
    if (columns.isEmpty) return const Center(child: Text('No columns shown'));
    TableRow row(List<String> cells, {TextStyle? style}) => TableRow(
      children: [
        for (final cell in cells)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(cell, style: style),
          ),
      ],
    );
    return SingleChildScrollView(
      child: Table(
        border: TableBorder.all(color: Theme.of(context).dividerColor),
        columnWidths: {
          for (final (i, c) in columns.indexed)
            i: FlexColumnWidth(layout.flexOf(c).toDouble()),
        },
        children: [
          row([
            for (final c in columns) c.title,
          ], style: const TextStyle(fontWeight: FontWeight.bold)),
          for (final item in rows) row([for (final c in columns) c.text(item)]),
        ],
      ),
    );
  }
}
