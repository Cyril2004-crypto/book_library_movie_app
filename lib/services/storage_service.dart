import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static const String favBox = "favorites";

  static Future<void> init() async {
    if (!Hive.isBoxOpen(favBox)) {
      await Hive.openBox(favBox);
    }
  }

  static List<Map<String, dynamic>> getFavorites() {
    final box = Hive.box(favBox);
    final items = box.get('items', defaultValue: <Map<String, dynamic>>[]);
    return List<Map<String, dynamic>>.from(items as List);
  }

  static Future<void> saveFavorites(List<Map<String, dynamic>> items) async {
    final box = Hive.box(favBox);
    await box.put('items', items);
  }
}
