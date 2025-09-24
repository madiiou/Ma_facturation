import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../engine/entite/Physical/user.dart';


class UserProvider with ChangeNotifier {
  User? _providerUser;
  bool _loggedIn = false;

  User? get providerUser => _providerUser;
  bool get loggedIn => _loggedIn;

  void setUser(User user) {
    _providerUser = user;
    _loggedIn = true;
    setLoginState(true);
    user.saveToPrefs();
    notifyListeners();
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
    setLoginState(false);
    _providerUser = null;
    _loggedIn = false;
    notifyListeners();
  }

  Future<void> setLoginState(bool isLoggedIn) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('login_state', isLoggedIn ? 'signed' : 'logout');
  }

  Future<String> getLoginState() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('login_state') ?? 'logout';
  }

  // Ajouter ce setter
  set loggedIn(bool value) {
    _loggedIn = value;
    notifyListeners();
  }
}
