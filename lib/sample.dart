import 'report/column_def.dart';

class Product {
  const Product(this.code, this.name, this.quantity, this.price);

  final String code;
  final String name;
  final int quantity;
  final double price;
}

/// Invented sample data.
const products = [
  Product('A-01', 'Notebook', 12, 25),
  Product('A-02', 'Pen, blue', 140, 4.5),
  Product('B-07', 'Desk lamp', 3, 310),
];

final productColumns = <ColumnDef<Product>>[
  ColumnDef(id: 'code', title: 'Code', value: (p) => p.code),
  ColumnDef(id: 'name', title: 'Name', value: (p) => p.name, flex: 3),
  ColumnDef(id: 'quantity', title: 'Quantity', value: (p) => p.quantity),
  ColumnDef(id: 'price', title: 'Price', value: (p) => p.price),
  ColumnDef(
    id: 'total',
    title: 'Total',
    value: (p) => p.quantity * p.price,
    inOutput: false,
  ),
];
