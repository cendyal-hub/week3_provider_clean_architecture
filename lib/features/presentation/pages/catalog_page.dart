import 'package:flutter/material.dart';
import 'package:week3_provider_clean_architecture/features/presentation/widgets/add_button_widget.dart';

class MyCatalog extends StatelessWidget {
  const MyCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ['Nasi Goreng', 'Sate Ayam', 'Es Teh', 'Ayam Bakar', 'Kopi'];
    return Scaffold(
            appBar: AppBar(
              title: const Text("Katalog Makanan"),
              actions: [
                IconButton(
                  onPressed: () => Navigator.pushNamed(context, '/cart'), 
                  icon: const Icon(Icons.shopping_cart))
              ],
            ),
            body: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(products[index]),
                  trailing: AddButton(item: products[index]),
                );
              }
            )
          );
  }
}