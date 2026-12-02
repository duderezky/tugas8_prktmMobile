import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  String _name = '';
  static const _nameKey = 'user_name';

  String get name => _name;
  bool get hasName => _name.isNotEmpty;

  UserProvider() {
    _loadName();
  }

  // ambil nama yang tersimpan saat aplikasi pertama kali dibuka
  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString(_nameKey) ?? '';
    notifyListeners();
  }

  // simpan nama ke memori aplikasi dan ke SharedPreferences
  Future<void> saveName(String newName) async {
    _name = newName;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, newName);
  }
}