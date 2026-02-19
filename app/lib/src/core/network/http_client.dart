import 'package:dio/dio.dart';
import '../config/app_config.dart';
import '../storage/token_store.dart';

class HttpClient {
  final Dio dio;
  HttpClient._(this.dio);

  static Future<HttpClient> create(TokenStore tokenStore) async {
    final dio = Dio(BaseOptions(baseUrl: AppConfig.apiBaseUrl));
    dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) async {
      final token = await tokenStore.read();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      handler.next(options);
    }));
    return HttpClient._(dio);
  }
}
