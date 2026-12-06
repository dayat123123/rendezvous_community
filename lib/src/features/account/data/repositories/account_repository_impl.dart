import 'dart:convert';
import 'dart:typed_data';

import 'package:rendezvous_community/src/core/error/community_exception.dart';
import 'package:rendezvous_community/src/core/network/social_remote_data_source.dart';
import 'package:rendezvous_community/src/features/account/domain/entities/community_data_export.dart';
import 'package:rendezvous_community/src/features/account/domain/repositories/account_repository.dart';

class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(
    this._api, {
    String? Function()? currentUsername,
    DateTime Function()? clock,
    this.exportPollInterval = const Duration(seconds: 2),
    this.exportWait = const Duration(minutes: 2),
    Future<void> Function(Duration)? sleep,
  }) : _currentUsername = currentUsername ?? (() => null),
       _clock = clock ?? DateTime.now,
       _sleep = sleep ?? Future<void>.delayed;

  final SocialRemoteDataSource _api;
  final String? Function() _currentUsername;
  final DateTime Function() _clock;
  final Future<void> Function(Duration) _sleep;
  final Duration exportPollInterval;
  final Duration exportWait;

  static const _encoder = JsonEncoder.withIndent('  ');
  static const _missingFunction = 'PGRST202';

  @override
  Future<CommunityDataExport> exportMyData() async {
    final data = await _exportData();
    final bytes = Uint8List.fromList(utf8.encode(_encoder.convert(data)));
    final owner = _username(data) ?? _currentUsername() ?? _api.currentUserId ?? '';
    return CommunityDataExport(bytes: bytes, fileName: CommunityDataExport.fileNameFor(owner, _clock()));
  }

  Future<Object?> _exportData() async {
    Object? job;
    try {
      job = await _api.rpcValue('request_data_export');
    } on CommunityException catch (e) {
      if (e.code != _missingFunction) rethrow;
      return _api.rpcValue('export_my_data');
    }
    final id = _field(job, 'id');
    if (id == null) throw const CommunityException(CommunityErrorKind.unknown, code: 'export_invalid_response');
    var waited = Duration.zero;
    while (true) {
      switch (_field(job, 'status')) {
        case 'ready':
          return _api.rpcValue('download_data_export', {'p_id': id});
        case 'queued' || 'processing':
          if (waited >= exportWait) {
            throw const CommunityException(CommunityErrorKind.unavailable, code: 'export_pending');
          }
          await _sleep(exportPollInterval);
          waited += exportPollInterval;
          job = await _api.rpcValue('data_export_status', {'p_id': id});
        case final status:
          throw CommunityException(CommunityErrorKind.unavailable, code: 'export_failed', message: status);
      }
    }
  }

  static String? _field(Object? data, String key) {
    if (data is! Map) return null;
    final value = data[key];
    return value is String && value.isNotEmpty ? value : null;
  }

  @override
  Future<void> deleteMyAccount() => _api.rpcValue('delete_my_account');

  static String? _username(Object? data) {
    if (data is! Map) return null;
    final profile = data['profile'];
    if (profile is! Map) return null;
    final username = profile['username'];
    return username is String && username.isNotEmpty ? username : null;
  }
}
