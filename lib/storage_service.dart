import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static Future<void> saveHistory(String a, String b, String pt, String kq) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('soA', a);
    await prefs.setString('soB', b);
    await prefs.setString('phepTinh', pt);
    await prefs.setString('ketQua', kq);
  }

  static Future<Map<String, String>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'soA': prefs.getString('soA') ?? "",
      'soB': prefs.getString('soB') ?? "",
      'phepTinh': prefs.getString('phepTinh') ?? "",
      'ketQua': prefs.getString('ketQua') ?? "0",
    };
  }
}