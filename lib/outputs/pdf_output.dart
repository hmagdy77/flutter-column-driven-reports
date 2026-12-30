import 'dart:typed_data';

import 'package:pdf/widgets.dart' as pw;

import '../report/column_layout.dart';

/// Latin text only: the built-in PDF font has no Arabic glyphs.
Future<Uint8List> toPdf<T>(ColumnLayout<T> layout, List<T> rows) {
  final columns = layout.outputColumns;
  final document = pw.Document();
  document.addPage(
    pw.MultiPage(
      build: (_) => [
        if (columns.isNotEmpty)
          pw.TableHelper.fromTextArray(
            headers: [for (final c in columns) c.title],
            data: [
              for (final row in rows) [for (final c in columns) c.text(row)],
            ],
            columnWidths: {
              for (final (i, c) in columns.indexed)
                i: pw.FlexColumnWidth(layout.flexOf(c).toDouble()),
            },
          ),
      ],
    ),
  );
  return document.save();
}
