import 'package:column_driven_reports/main.dart';
import 'package:column_driven_reports/outputs/csv_output.dart';
import 'package:column_driven_reports/outputs/pdf_output.dart';
import 'package:column_driven_reports/report/column_def.dart';
import 'package:column_driven_reports/report/column_layout.dart';
import 'package:column_driven_reports/sample.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

List<String> ids(List<ColumnDef<Product>> columns) =>
    columns.map((c) => c.id).toList();

void main() {
  final layout = ColumnLayout(productColumns);
  ColumnDef<Product> column(String id) =>
      productColumns.firstWhere((c) => c.id == id);

  test('screen and export are independent switches', () {
    expect(ids(layout.screenColumns), contains('total'));
    expect(ids(layout.outputColumns), isNot(contains('total')));

    final changed = layout.change(column('code'), onScreen: false);
    expect(ids(changed.screenColumns), isNot(contains('code')));
    expect(ids(changed.outputColumns), contains('code'));
  });

  test('a later change keeps the earlier one and leaves the source alone', () {
    final changed = layout
        .change(column('name'), flex: 5)
        .change(column('name'), inOutput: false);
    expect(changed.flexOf(column('name')), 5);
    expect(changed.isInOutput(column('name')), isFalse);
    expect(layout.flexOf(column('name')), 3);
  });

  test(
    'CSV follows the export columns, keeps numbers bare and quotes text',
    () {
      expect(toCsv(layout, products).split('\r\n').take(3), [
        'Code,Name,Quantity,Price',
        'A-01,Notebook,12,25.00',
        'A-02,"Pen, blue",140,4.50',
      ]);
    },
  );

  test('CSV text cannot start a formula, a negative number stays a number', () {
    final csv = toCsv(ColumnLayout(productColumns), const [
      Product('=1+1', 'say "hi"', -2, 1),
    ]);
    expect(csv.split('\r\n').last, '\'=1+1,"say ""hi""",-2,1.00');
  });

  test('PDF is produced, also with every column switched off', () async {
    var none = layout;
    for (final c in productColumns) {
      none = none.change(c, inOutput: false);
    }
    for (final l in [layout, none]) {
      expect((await toPdf(l, products)).take(4), '%PDF'.codeUnits);
    }
  });

  testWidgets('hiding a column on screen removes its header', (tester) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const ColumnOnceApp());
    // Once in the settings list, once as the table header.
    expect(find.text('Code'), findsNWidgets(2));
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();
    expect(find.text('Code'), findsOneWidget);
  });
}
