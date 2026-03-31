import 'package:flutter/material.dart';
import 'storage_service.dart';
import 'screen2.dart';

class CalculatorScreen1 extends StatefulWidget {
  const CalculatorScreen1({super.key});
  @override
  State<CalculatorScreen1> createState() => _CalculatorScreen1State();
}

class _CalculatorScreen1State extends State<CalculatorScreen1> {
  String result = "0";
  final TextEditingController _c1 = TextEditingController();
  final TextEditingController _c2 = TextEditingController();
  final TextEditingController _cPhepTinh = TextEditingController();

  @override
  void initState() {
    super.initState();
    _restoreData();
  }

  void _restoreData() async {
    final data = await StorageService.loadHistory();
    setState(() {
      _c1.text = data['soA'] ?? '';
      _c2.text = data['soB'] ?? '';
      _cPhepTinh.text = data['phepTinh'] ?? '';
      result = data['ketQua'] ?? '0';
    });
  }

  String tinhToan(String s1, String s2, String phepTinh) {
    double n1 = double.tryParse(s1) ?? 0;
    double n2 = double.tryParse(s2) ?? 0;
    switch (phepTinh) {
      case '+': return (n1 + n2).toString();
      case '-': return (n1 - n2).toString();
      case '*': return (n1 * n2).toString();
      case '/': return n2 != 0 ? (n1 / n2).toString() : "Lỗi";
      default: return "N/A";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Kết Quả Gần Nhất', style: TextStyle(color: Colors.grey, fontSize: 18)),
            Text(result, style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Color(0xFF003366))),
            const SizedBox(height: 50),
            ElevatedButton.icon(
              onPressed: () async {
                final res = await Navigator.push(context, MaterialPageRoute(builder: (context) => CalculationScreen(onCalculate: tinhToan, c1: _c1, c2: _c2, cPhepTinh: _cPhepTinh)));
                if (res != null) setState(() => result = res);
              },
              icon: const Icon(Icons.calculate, color: Colors.white),
              label: const Text("Mở Bảng Tính", style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF003366)),
            ),
          ],
        ),
      ),
    );
  }
}