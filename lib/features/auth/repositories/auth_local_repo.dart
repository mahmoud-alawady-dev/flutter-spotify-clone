import 'package:flutter/material.dart';
import 'package:music_app/core/constants/prefs_const.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_local_repo.g.dart';

// @riverpod
@Riverpod(keepAlive: true)
AuthLocalRepo authLocalRepo(AuthLocalRepoRef ref) {
  return AuthLocalRepo();
}

class AuthLocalRepo {
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  void setToken(String? token) {
    if (token != null) {
      _prefs.setString(PrefsConst.tokenKey, token);
      debugPrint('token set');
    }
  }

  String? getToken() {
    final token = _prefs.getString(PrefsConst.tokenKey);
    debugPrint('token: $token');
    return token;
  }

  void rmToken() {
    debugPrint('token rm');
    _prefs.clear();
  }

  /* await
  void setToken(String? token) async {
    if (token != null) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString(PrefsConst.tokenKey, token);
    }
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(PrefsConst.tokenKey);
  }
  */
}
