import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../providers/app_providers.dart';

class InvoicesScreen extends ConsumerWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sales = ref.watch(salesProvider).value ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('الفواتير والمبيعات')),
      body: sales.isEmpty
          ? const Center(child: Text('لا توجد فواتير مبيعات بعد', style: TextStyle(color: AppColors.textSecondary)))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: sales.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (ctx, i) {
                final s = sales[sales.length - 1 - i];
                return Card(
                  child: ListTile(
                    title: Text(s.invoiceNumber, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${s.customerName} | ${DateFormat('yyyy/MM/dd - hh:mm a').format(s.createdAt)}'),
                    trailing: Text('${s.finalTotal.toStringAsFixed(2)} ج.م', style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                );
              },
            ),
    );
  }
}
