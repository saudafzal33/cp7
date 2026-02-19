import 'package:dio/dio.dart';

class AuthApi {
  final Dio dio;
  AuthApi(this.dio);

  Future<String> signup({required String email, required String password}) async {
    final res = await dio.post('/auth/signup', data: {'email': email, 'password': password});
    return res.data['token'] as String;
  }

  Future<String> login({required String email, required String password}) async {
    final res = await dio.post('/auth/login', data: {'email': email, 'password': password});
    return res.data['token'] as String;
  }
}
