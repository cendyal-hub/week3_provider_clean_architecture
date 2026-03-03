import 'package:flutter/material.dart';
import 'package:week3_provider_clean_architecture/features/presentation/pages/cart_page.dart';
import 'package:week3_provider_clean_architecture/features/presentation/pages/catalog_page.dart';

class AppRouter {
  static const String catalog = '/';
  static const String cart = '/cart';
  static Map<String, WidgetBuilder> get routes => {
    catalog: (context) => const CatalogPage(),
    cart: (context) => const MyCart(),
  };
}
