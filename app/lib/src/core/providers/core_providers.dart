import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../storage/token_store.dart';
import '../network/http_client.dart';

final tokenStoreProvider = Provider<TokenStore>((ref) => TokenStore());

final httpClientProvider = FutureProvider<HttpClient>((ref) async {
  final store = ref.read(tokenStoreProvider);
  return HttpClient.create(store);
});
