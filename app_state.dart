import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

final ValueNotifier<int> selectModel = ValueNotifier(0);

Future<void> saveSelectModel(int newValue) async {
  await _saveSharedPreferences("SelectModel", newValue);
}

Future<int> loadSelectModel() async {
  final x = await _loadSharedPreferences("SelectModel");
  return x;
}

// SelectModel
Future<void> _saveSharedPreferences(String name, int newValue) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(name, newValue);
  await prefs.reload();
}

Future<int> _loadSharedPreferences(String name) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  final x = prefs.getInt(name) ?? 0;
  return x;
}


