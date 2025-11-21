import 'package:flutter/material.dart';

import 'decrement_page.dart';
import 'increment_page.dart';


class HomePage extends StatelessWidget {
  // Mendefinisikan nama rute sebagai konstanta untuk menghindari kesalahan ketik
  static const String routeName = '/';

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Pindah ke halaman increment menggunakan nama rutenya
                Navigator.pushNamed(context, IncrementPage.routeName);
              },
              child: const Text('Ke Halaman Increment (Nilai +)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Pindah ke halaman decrement menggunakan nama rutenya
                Navigator.pushNamed(context, DecrementPage.routeName);
              },
              child: const Text('Ke Halaman Decrement (Nilai -)'),
            ),
          ],
        ),
      ),
    );
  }
}