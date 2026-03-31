import 'package:flutter/material.dart';
import 'storage_service.dart';

class CalculationScreen extends StatelessWidget {
  final String Function(String, String, String) onCalculate;
  final TextEditingController c1, c2, cPhepTinh;

  const CalculationScreen({super.key, required this.onCalculate, required this.c1, required this.c2, required this.cPhepTinh});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thực hiện phép tính'), backgroundColor: const Color(0xFF003366), foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: c1, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Số A')),
            TextField(controller: cPhepTinh, decoration: const InputDecoration(labelText: 'Phép tính (+, -, *, /)')),
            TextField(controller: c2, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Số B')),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () async {
                String kq = onCalculate(c1.text, c2.text, cPhepTinh.text);
                await StorageService.saveHistory(c1.text, c2.text, cPhepTinh.text, kq);
                if (context.mounted) Navigator.pop(context, kq);
              },
              child: const Text('=', style: TextStyle(fontSize: 40)),
            ),
          ],
        ),
      ),
    );
  }
}