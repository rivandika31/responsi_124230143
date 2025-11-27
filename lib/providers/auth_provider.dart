import 'package:flutter/material.dart';
import '../utils/shared_prefs.dart';

class AuthProvider extends ChangeNotifier {
  String? username;


  Future<bool> login(String user, String pass) async {
    final ok = await SharedPref.login(user, pass);
    if (ok) {
      username = user;
      await SharedPref.setLoginStatus(true);
      notifyListeners();
    }
    return ok;
  }


  Future<void> register(String user, String pass) async {
    await SharedPref.saveUser(user, pass);
  }


  Future<void> logout() async {
    username = null;
    await SharedPref.setLoginStatus(false);
    notifyListeners();
  }
}