import 'package:flutter/material.dart';

class PageParametres extends StatelessWidget {
  const PageParametres({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parametres"),
      ),
      body: const Center(
        child: Text("Page Parametres"),
      ),
    );
  }
}