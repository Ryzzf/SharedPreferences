import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider with ChangeNotifier {
  static const String keyUsername = "username";

  String _username = "";
  String get username => _username;

  UserProvider() {
    loadUsername();
  }

  void loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString(keyUsername) ?? "";
    notifyListeners();
  }

  void saveUsername(String nama) async {
    _username = nama;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(keyUsername, nama);
  }

  void deleteUsername() async {
  _username = "";
  notifyListeners();

  final prefs = await SharedPreferences.getInstance();
  prefs.remove(keyUsername);
}

}
