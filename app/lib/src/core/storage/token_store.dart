import 'package:shared_preferences/shared_preferences.dart';

class TokenStore {
  static const _k = 'auth_token';
  Future<void> write(String token) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_k, token);
  }
  Future<String?> read() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_k);
  }
  Future<void> clear() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_k);
  }
}
