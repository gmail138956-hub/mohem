import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String barcode;
  final double sellPrice;
  final double costPrice;
  final double quantity;
  final String category;
  final String unit;
  final double minStock;

  const Product({
    required this.id,
    required this.name,
    required this.barcode,
    required this.sellPrice,
    required this.costPrice,
    required this.quantity,
    this.category = 'عام',
    this.unit = 'قطعة',
    this.minStock = 5.0,
  });

  bool get isLowStock => quantity <= minStock;

  Product copyWith({
    String? id, String? name, String? barcode, double? sellPrice,
    double? costPrice, double? quantity, String? category, String? unit, double? minStock,
  }) => Product(
    id: id ?? this.id, name: name ?? this.name, barcode: barcode ?? this.barcode,
    sellPrice: sellPrice ?? this.sellPrice, costPrice: costPrice ?? this.costPrice,
    quantity: quantity ?? this.quantity, category: category ?? this.category,
    unit: unit ?? this.unit, minStock: minStock ?? this.minStock,
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'barcode': barcode, 'sellPrice': sellPrice,
    'costPrice': costPrice, 'quantity': quantity, 'category': category,
    'unit': unit, 'minStock': minStock,
  };

  factory Product.fromJson(Map<String, dynamic> j) => Product(
    id: j['id'] ?? '', name: j['name'] ?? '', barcode: j['barcode'] ?? '',
    sellPrice: (j['sellPrice'] as num?)?.toDouble() ?? 0.0,
    costPrice: (j['costPrice'] as num?)?.toDouble() ?? 0.0,
    quantity: (j['quantity'] as num?)?.toDouble() ?? 0.0,
    category: j['category'] ?? 'عام', unit: j['unit'] ?? 'قطعة',
    minStock: (j['minStock'] as num?)?.toDouble() ?? 5.0,
  );

  @override
  List<Object?> get props => [id, name, barcode, sellPrice, costPrice, quantity, category, unit, minStock];
}

class CartLine extends Equatable {
  final String productId;
  final String productName;
  final double quantity;
  final double unitPrice;
  final double costPrice;

  const CartLine({
    required this.productId, required this.productName,
    required this.quantity, required this.unitPrice, required this.costPrice,
  });

  double get total => quantity * unitPrice;

  CartLine copyWith({double? quantity}) => CartLine(
    productId: productId, productName: productName,
    quantity: quantity ?? this.quantity, unitPrice: unitPrice, costPrice: costPrice,
  );

  Map<String, dynamic> toJson() => {
    'productId': productId, 'productName': productName,
    'quantity': quantity, 'unitPrice': unitPrice, 'costPrice': costPrice,
  };

  factory CartLine.fromJson(Map<String, dynamic> j) => CartLine(
    productId: j['productId'] ?? '', productName: j['productName'] ?? '',
    quantity: (j['quantity'] as num?)?.toDouble() ?? 1.0,
    unitPrice: (j['unitPrice'] as num?)?.toDouble() ?? 0.0,
    costPrice: (j['costPrice'] as num?)?.toDouble() ?? 0.0,
  );

  @override
  List<Object?> get props => [productId, productName, quantity, unitPrice, costPrice];
}

class Sale extends Equatable {
  final String id;
  final String invoiceNumber;
  final String customerName;
  final List<CartLine> lines;
  final double finalTotal;
  final DateTime createdAt;

  const Sale({
    required this.id, required this.invoiceNumber, this.customerName = 'عميل نقدي',
    required this.lines, required this.finalTotal, required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id, 'invoiceNumber': invoiceNumber, 'customerName': customerName,
    'lines': lines.map((l) => l.toJson()).toList(), 'finalTotal': finalTotal,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Sale.fromJson(Map<String, dynamic> j) => Sale(
    id: j['id'] ?? '', invoiceNumber: j['invoiceNumber'] ?? '',
    customerName: j['customerName'] ?? 'عميل نقدي',
    lines: (j['lines'] as List?)?.map((e) => CartLine.fromJson(e)).toList() ?? [],
    finalTotal: (j['finalTotal'] as num?)?.toDouble() ?? 0.0,
    createdAt: DateTime.tryParse(j['createdAt']?.toString() ?? '') ?? DateTime.now(),
  );

  @override
  List<Object?> get props => [id, invoiceNumber, customerName, lines, finalTotal, createdAt];
}
