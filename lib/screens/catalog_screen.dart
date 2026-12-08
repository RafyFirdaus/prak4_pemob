// Refactoring Challenge (Tugas 4) — Halaman Katalog dengan Riverpod
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../models/item.dart';
import '../providers/cart_provider.dart';

class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  static final NumberFormat _rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static const List<Item> catalog = [
    Item(name: 'Laptop', price: 10000000),
    Item(name: 'Mouse', price: 200000),
    Item(name: 'Keyboard', price: 500000),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Barang'),
        actions: [
          Consumer(
            builder: (context, ref, child) {
              final itemCount = ref.watch(cartProvider).length;
              return IconButton(
                onPressed: () => Navigator.pushNamed(context, '/cart'),
                icon: Badge(
                  isLabelVisible: itemCount > 0,
                  label: Text('$itemCount'),
                  child: const Icon(Icons.shopping_cart),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: catalog.length,
        itemBuilder: (context, index) {
          final item = catalog[index];
          return ListTile(
            title: Text(item.name),
            subtitle: Text(_rupiah.format(item.price)),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                ref.read(cartProvider.notifier).addItem(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.name} ditambahkan!')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
