import 'package:flutter/material.dart';
import 'package:week3_provider_clean_architecture/core/routes/app_router.dart';
import 'package:week3_provider_clean_architecture/injection.dart';

void main() => runApp(buildApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.catalog,
      routes: AppRouter.routes,
    );
  }
}

