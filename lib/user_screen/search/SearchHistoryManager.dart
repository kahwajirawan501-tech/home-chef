import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SearchHistoryManager {
  static const String _key = 'recent_searches';
  static const int _maxItems = 10;

  /// استرجاع السجل
  static Future<List<Map<String, String>>> getSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_key);
    if (jsonStr == null) return [];

    final List decoded = json.decode(jsonStr);
    return decoded.map((e) => Map<String, String>.from(e)).toList();
  }

  /// إضافة بحث جديد (كلمة + نوع)
  static Future<void> addSearch(String keyword, String type) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, String>> items = await getSearches();

    // إزالة أي تكرار لنفس الكلمة ونفس النوع
    items.removeWhere((e) =>
    e['keyword']?.toLowerCase() == keyword.toLowerCase() &&
        e['type']?.toLowerCase() == type.toLowerCase());

    // إضافة الجديد في البداية
    items.insert(0, {'keyword': keyword, 'type': type});

    // تقليص القائمة
    if (items.length > _maxItems) {
      items.removeRange(_maxItems, items.length);
    }

    // حفظ
    await prefs.setString(_key, json.encode(items));
  }

  /// حذف السجل
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
