import 'package:rendezvous_community/src/core/network/json_values.dart';
import 'package:rendezvous_community/src/core/network/social_remote_data_source.dart';
import 'package:rendezvous_community/src/features/notices/domain/entities/community_notice.dart';
import 'package:rendezvous_community/src/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._api, {String? Function()? language}) : _language = language;

  final SocialRemoteDataSource _api;
  final String? Function()? _language;

  @override
  Future<CommunityNotice> get(String id) async {
    final data = jsonMap(
      await _api.rpcValue('get_app_notice', {
        'p_id': id,
        if (_language?.call() case final language?) 'p_language': language,
      }),
    );
    return CommunityNotice.fromJson(data, id: id);
  }
}
