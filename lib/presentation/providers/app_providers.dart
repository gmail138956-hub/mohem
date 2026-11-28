import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/json_store.dart';
import '../../domain/entities/models.dart';

class ProductsNotifier extends StateNotifier<AsyncValue<List<Product>>> {
  ProductsNotifier() : super(const AsyncValue.loading()) { load(); }

  Future<void> load() async {
    final raw = await JsonStore.instance.load('products');
    state = AsyncValue.data(raw.map(Product.fromJson).toList());
  }

  Future<void> save(Product item) async {
    final list = List<Product>.from(state.value ?? []);
    final idx = list.indexWhere((p) => p.id == item.id);
    if (idx >= 0) list[idx] = item; else list.add(item);
    await JsonStore.instance.save('products', list.map((e) => e.toJson()).toList());
    state = AsyncValue.data(list);
  }

  Future<void> delete(String id) async {
    final list = (state.value ?? []).where((p) => p.id != id).toList();
    await JsonStore.instance.save('products', list.map((e) => e.toJson()).toList());
    state = AsyncValue.data(list);
  }
}

final productsProvider = StateNotifierProvider<ProductsNotifier, AsyncValue<List<Product>>>((ref) => ProductsNotifier());

class SalesNotifier extends StateNotifier<AsyncValue<List<Sale>>> {
  SalesNotifier() : super(const AsyncValue.loading()) { load(); }

  Future<void> load() async {
    final raw = await JsonStore.instance.load('sales');
    state = AsyncValue.data(raw.map(Sale.fromJson).toList());
  }

  Future<void> save(Sale item) async {
    final list = List<Sale>.from(state.value ?? [])..add(item);
    await JsonStore.instance.save('sales', list.map((e) => e.toJson()).toList());
    state = AsyncValue.data(list);
  }
}

final salesProvider = StateNotifierProvider<SalesNotifier, AsyncValue<List<Sale>>>((ref) => SalesNotifier());

class PosController extends StateNotifier<List<CartLine>> {
  PosController() : super(const []);

  void addProduct(Product p) {
    final idx = state.indexWhere((l) => l.productId == p.id);
    if (idx >= 0) {
      final list = List<CartLine>.from(state);
      list[idx] = list[idx].copyWith(quantity: list[idx].quantity + 1);
      state = list;
    } else {
      state = [...state, CartLine(productId: p.id, productName: p.name, quantity: 1, unitPrice: p.sellPrice, costPrice: p.costPrice)];
    }
  }

  void updateQty(String id, double qty) {
    if (qty <= 0) {
      state = state.where((l) => l.productId != id).toList();
    } else {
      state = state.map((l) => l.productId == id ? l.copyWith(quantity: qty) : l).toList();
    }
  }

  void clear() => state = const [];
}

final posProvider = StateNotifierProvider<PosController, List<CartLine>>((ref) => PosController());
