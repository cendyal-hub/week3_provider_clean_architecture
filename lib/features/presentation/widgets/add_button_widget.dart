import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week3_provider_clean_architecture/features/presentation/providers/cart_provider.dart';

class AddButton extends StatelessWidget {
  final String item;
  const AddButton({required this.item, super.key});
  @override
  Widget build(BuildContext context) {
    final isInCart = context.select<CartModel, bool>((cart) => cart.isInCart(item));

    return TextButton(
      onPressed: isInCart
          ? null
          : () {
            context.read<CartModel>().addItem(item);
          },
      child: isInCart
          ? const Icon(Icons.check, color: Colors.green)
          : const Text('TAMBAH'),
    );
  }
}