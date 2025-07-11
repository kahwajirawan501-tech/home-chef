import 'package:shared_preferences/shared_preferences.dart';

class SearchHistoryManager {
  static const String _key = 'recent_keywords';
  static const int _maxKeywords = 10;

  /// استرجاع قائمة الكلمات
  static Future<List<String>> getKeywords() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  /// إضافة كلمة جديدة
  static Future<void> addKeyword(String keyword) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> keywords = prefs.getStringList(_key) ?? [];

    // إزالة التكرار إن وجد
    keywords.remove(keyword);

    // إضافة الكلمة في البداية
    keywords.insert(0, keyword);

    // التأكد من العدد لا يتجاوز 10
    if (keywords.length > _maxKeywords) {
      keywords = keywords.sublist(0, _maxKeywords);
    }

    await prefs.setStringList(_key, keywords);
  }

  /// حذف كل الكلمات (اختياري)
  static Future<void> clearKeywords() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
