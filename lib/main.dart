import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:pr_crud_103022400035/app_binding.dart';
import 'package:pr_crud_103022400035/presentation/pages/barang_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter CRUD Sqflite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      initialBinding: AppBinding(),
      home: const BarangPage(),
    );
  }
}