import 'dart:async';

import 'package:http/http.dart' as http;

class TimeoutHttpClient extends http.BaseClient {
  TimeoutHttpClient(
    this._inner, {
    this.timeout = const Duration(seconds: 30),
    this.storageTimeout = const Duration(seconds: 90),
  });

  final http.Client _inner;
  final Duration timeout;
  final Duration storageTimeout;

  Duration timeoutFor(http.BaseRequest request) => request.url.path.contains('/storage/v1/') ? storageTimeout : timeout;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    final limit = timeoutFor(request);
    return _inner
        .send(request)
        .timeout(
          limit,
          onTimeout: () =>
              throw TimeoutException('No response from ${request.url.host} within ${limit.inSeconds}s', limit),
        );
  }
}
