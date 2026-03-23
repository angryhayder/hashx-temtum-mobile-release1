import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/common/ws_connection.dart';
import 'package:tourist/models/user/user.dart';
import 'package:tourist/services/auth_service.dart';

class Auth with ChangeNotifier {
  final _authService = GetIt.I.get<AuthService>();
  final _storage = GetIt.I.get<FlutterSecureStorage>();

  User? user;
  String? _accessToken;

  bool get isConnected => _accessToken != null;

  Future<void> init() async {
    final accessToken = await _getAccessToken();
    if (accessToken != null) {
      _accessToken = accessToken;
      await _getUserData();
    }
  }

  Future<void> login({required String email, required String password}) async {
    final accessToken = await _authService.login(
      email: email,
      password: password,
    );
    await _saveAccessToken(accessToken!);

    await _getUserData();
  }

  Future<void> logout() async {
    try {
      final wsConnection = GetIt.I.get<WsConnection>();
      await reset();
      await wsConnection.disconnect();
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> refresh() async {
    user = await _authService.getUserData();
    notifyListeners();
  }

  Future<void> _getUserData() async {
    try {
      user = await _authService.getUserData();
      notifyListeners();

      final wsConnection = GetIt.I.get<WsConnection>();
      wsConnection.connect(_accessToken!);
    } catch (e) {
      reset();
    }
  }

  Future<void> reset() async {
    await _saveAccessToken(null);
    user = null;
    notifyListeners();
  }

  Future<void> register(
      {required String email,
      required String phone,
      required String password}) async {
    final cookies = await _authService.register(
      email: email,
      phone: phone,
      password: password,
    );

    _saveCookies(cookies);
  }

  Future<void> _saveCookies(String? cookies) =>
      _storage.write(key: "cookies", value: cookies);

  Future<void> _saveAccessToken(String? accessToken) async {
    _accessToken = accessToken;
    await _storage.write(key: "access_token", value: accessToken);
  }

  Future<String?> _getAccessToken() => _storage.read(key: "access_token");
}
