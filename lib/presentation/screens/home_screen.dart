import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../providers/app_providers.dart';
import 'pos_screen.dart';
import 'products_screen.dart';
import 'invoices_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sales = ref.watch(salesProvider).value ?? [];
    final products = ref.watch(productsProvider).value ?? [];
    final totalSales = sales.fold(0.0, (s, e) => s + e.finalTotal);
    final lowStock = products.where((p) => p.isLowStock).length;

    return Scaffold(
      appBar: AppBar(title: const Text('My Store - لوحة التحكم')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: AppColors.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset('assets/MyStore.png', height: 48),
                  const SizedBox(height: 8),
                  const Text('My Store', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const Text('أفضل سيستم مبيعات متكامل', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.point_of_sale, color: AppColors.accent),
              title: const Text('نقطة البيع (الكاشير)'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PosScreen())),
            ),
            ListTile(
              leading: const Icon(Icons.inventory_2, color: AppColors.info),
              title: const Text('المنتجات والمخزون'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductsScreen())),
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long, color: AppColors.success),
              title: const Text('الفواتير والمبيعات'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InvoicesScreen())),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _statCard('إجمالي المبيعات', '${totalSales.toStringAsFixed(0)} ج.م', AppColors.accent)),
                const SizedBox(width: 12),
                Expanded(child: _statCard('عدد الفواتير', '${sales.length}', AppColors.primaryLight)),
              ],
            ),
            if (lowStock > 0) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.error),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber, color: AppColors.error),
                    const SizedBox(width: 8),
                    Text('تنبيه: لديك $lowStock أصناف أوشكت على النفاد', style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            const Text('الوصول السريع', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _quickCard(context, 'نقطة البيع (POS)', Icons.point_of_sale, AppColors.accent, const PosScreen()),
                  _quickCard(context, 'المنتجات والمخزون', Icons.inventory_2, AppColors.info, const ProductsScreen()),
                  _quickCard(context, 'الفواتير السابقة', Icons.receipt_long, AppColors.success, const InvoicesScreen()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String val, Color c) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          const SizedBox(height: 6),
          Text(val, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: c)),
        ],
      ),
    ),
  );

  Widget _quickCard(BuildContext context, String title, IconData icon, Color c, Widget page) => Card(
    child: InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 38, color: c),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    ),
  );
}
