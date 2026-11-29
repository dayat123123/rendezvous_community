import 'package:rendezvous_community/src/features/feed/domain/entities/comment_audience.dart';
import 'package:rendezvous_community/src/features/feed/domain/entities/post.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';
import 'package:rendezvous_community/src/shared/domain/entities/attachment.dart';

abstract interface class IdeaRepository {
  Future<IdeaConfig> ideaConfig();

  Future<Post> createIdeaPost({
    required String body,
    required IdeaDraft idea,
    List<Attachment> attachments = const [],
    String? clientId,
    CommentAudience? commentAudience,
  });

  Future<PostIdea> followIdea(String postId, {bool follow = true});

  Future<PostIdea> closeIdea(String postId);
}
