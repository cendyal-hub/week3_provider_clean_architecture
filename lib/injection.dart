import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week3_provider_clean_architecture/features/data/repositories/cart_repositories_impl.dart';
import 'package:week3_provider_clean_architecture/features/presentation/providers/cart_provider.dart';
import 'package:week3_provider_clean_architecture/main.dart';

Widget buildApp() {
  final cartRepository = CartRepositoryImpl();
  return ChangeNotifierProvider(
    create: (_) => CartProvider(repository: cartRepository),
    child: const MyApp(),
  );
}

void main() => runApp(buildApp());
