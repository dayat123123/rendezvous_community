import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/core/auth/session_tokens.dart';
import 'package:rendezvous_community/src/core/network/social_remote_data_source.dart';
import 'package:rendezvous_community/src/core/network/timeout_http_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _Tokens implements SessionTokens {
  @override
  String? get currentUserId => 'u-1';

  @override
  Future<String> accessToken() async => 'jwt';

  @override
  Future<String> refreshUserId() async => 'u-1';
}

const _short = Duration(milliseconds: 50);

MockClient _silent() => MockClient((_) => Completer<http.Response>().future);

void main() {
  test('a request with no response fails with TimeoutException', () async {
    final client = TimeoutHttpClient(_silent(), timeout: _short, storageTimeout: _short);

    await expectLater(
      client.get(Uri.parse('http://api.test/rest/v1/rpc/create_post')),
      throwsA(isA<TimeoutException>()),
    );
  });

  test('a response in time passes through unchanged', () async {
    final client = TimeoutHttpClient(
      MockClient((request) async => http.Response('[1]', 200, request: request)),
      timeout: _short,
    );

    final response = await client.get(Uri.parse('http://api.test/rest/v1/rpc/feed'));

    expect(response.statusCode, 200);
    expect(response.body, '[1]');
  });

  test('storage requests get the longer limit', () {
    final client = TimeoutHttpClient(_silent());
    http.Request at(String path) => http.Request('POST', Uri.parse('http://api.test$path'));

    expect(client.timeoutFor(at('/rest/v1/rpc/create_post')), const Duration(seconds: 30));
    expect(client.timeoutFor(at('/functions/v1/x')), const Duration(seconds: 30));
    expect(client.timeoutFor(at('/storage/v1/object/post-media/a.jpg')), const Duration(seconds: 90));
  });

  test('an RPC through a silent connection ends as a network error', () async {
    final supabase = SupabaseClient(
      'http://api.test',
      'anon',
      httpClient: TimeoutHttpClient(_silent(), timeout: _short),
    );
    final api = SupabaseSocialDataSource(supabase, _Tokens(), supabaseUrl: 'http://api.test', anonKey: 'anon');

    await expectLater(
      api.rpcValue('create_post', {'p_body': 'Test'}),
      throwsA(isA<CommunityException>().having((e) => e.kind, 'kind', CommunityErrorKind.network)),
    );
  });
}
