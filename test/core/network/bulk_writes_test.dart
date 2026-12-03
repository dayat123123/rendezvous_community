import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/core/auth/session_tokens.dart';
import 'package:rendezvous_community/src/core/network/social_remote_data_source.dart';
import 'package:rendezvous_community/src/features/stocks/data/repositories/stock_repository_impl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _Tokens implements SessionTokens {
  @override
  String? get currentUserId => 'u-1';

  @override
  Future<String> accessToken() async => 'jwt';

  @override
  Future<String> refreshUserId() async => 'u-1';
}

void main() {
  final requests = <http.Request>[];
  late StockRepositoryImpl stocks;

  setUp(() {
    requests.clear();
    final httpClient = MockClient((request) async {
      requests.add(request);
      return http.Response('', 201, request: request);
    });
    final client = SupabaseClient('http://api.test', 'anon', httpClient: httpClient);
    final api = SupabaseSocialDataSource(client, _Tokens(), supabaseUrl: 'http://api.test', anonKey: 'anon');
    stocks = StockRepositoryImpl(api);
  });

  test('watchMany sends one upsert that ignores duplicates', () async {
    await stocks.watchMany(['BACH', 'BBCA']);

    final request = requests.single;
    expect(request.method, 'POST');
    expect(request.url.path, '/rest/v1/stock_watchers');
    expect(request.url.queryParameters['on_conflict'], 'user_id,stock_code');
    expect(request.headers['Prefer'], contains('resolution=ignore-duplicates'));
    expect(request.body, contains('"stock_code":"BACH"'));
  });

  test('unwatchMany sends one delete filtered by the codes', () async {
    await stocks.unwatchMany(['BACH']);

    final request = requests.single;
    expect(request.method, 'DELETE');
    expect(request.url.path, '/rest/v1/stock_watchers');
    expect(request.url.queryParameters['user_id'], 'eq.u-1');
    expect(request.url.queryParameters['stock_code'], 'in.("BACH")');
  });

  test('hosts calling through StockRepository reach the batch requests', () async {
    final StockRepository repository = stocks;

    await repository.watchMany(['BACH']);
    await repository.unwatchMany(['BACH']);

    expect(requests.map((r) => r.method), ['POST', 'DELETE']);
  });
}
