import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import 'outputs/csv_output.dart';
import 'outputs/pdf_output.dart';
import 'outputs/screen_table.dart';
import 'report/column_layout.dart';
import 'sample.dart';

void main() => runApp(const ColumnOnceApp());

class ColumnOnceApp extends StatelessWidget {
  const ColumnOnceApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    title: 'Column-driven reports',
    debugShowCheckedModeBanner: false,
    home: ReportPage(),
  );
}

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  ColumnLayout<Product> layout = ColumnLayout(productColumns);

  void _showCsv() => showDialog<void>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('CSV'),
      content: SelectableText(toCsv(layout, products)),
    ),
  );

  Future<void> _sharePdf() async => Printing.sharePdf(
    bytes: await toPdf(layout, products),
    filename: 'report.pdf',
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('One column definition'),
      actions: [
        TextButton(onPressed: _showCsv, child: const Text('CSV')),
        TextButton(onPressed: _sharePdf, child: const Text('PDF')),
      ],
    ),
    body: Column(
      children: [
        for (final c in layout.columns)
          Row(
            children: [
              SizedBox(
                width: 90,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(c.title),
                ),
              ),
              Checkbox(
                value: layout.isOnScreen(c),
                onChanged: (v) =>
                    setState(() => layout = layout.change(c, onScreen: v)),
              ),
              const Text('screen'),
              Checkbox(
                value: layout.isInOutput(c),
                onChanged: (v) =>
                    setState(() => layout = layout.change(c, inOutput: v)),
              ),
              const Text('export'),
              Expanded(
                child: Slider(
                  min: 1,
                  max: 6,
                  divisions: 5,
                  label: 'width ${layout.flexOf(c)}',
                  value: layout.flexOf(c).clamp(1, 6).toDouble(),
                  onChanged: (v) => setState(
                    () => layout = layout.change(c, flex: v.round()),
                  ),
                ),
              ),
            ],
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ScreenTable(layout: layout, rows: products),
          ),
        ),
      ],
    ),
  );
}
