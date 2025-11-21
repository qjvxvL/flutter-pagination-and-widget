import 'package:flutter/material.dart';
import 'decrement_page.dart';
import 'home_Page.dart';
import 'increment_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Named Routes Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Rute awal ketika aplikasi pertama kali dijalankan
      initialRoute: HomePage.routeName,
      // Daftar semua rute yang tersedia di dalam aplikasi
      routes: {
        HomePage.routeName: (context) => const HomePage(),
        IncrementPage.routeName: (context) => const IncrementPage(),
        DecrementPage.routeName: (context) => const DecrementPage(),
      },
    );
  }
}