import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rendezvous_community/rendezvous_community.dart';
import 'package:rendezvous_community/src/features/support/presentation/widgets/community_support_badge.dart';

class _MockSupport extends Mock implements SupportRepository {}

class _MockChat extends Mock implements ChatRepository {}

void main() {
  test('the support badge survives a room activity watch that fails before sign-in', () async {
    final support = _MockSupport();
    final chat = _MockChat();
    final supportChat = _MockChat();
    when(
      () => chat.watchRoomActivity(),
    ).thenAnswer((_) => Stream.error(const CommunityException.unauthenticated('not signed in')));
    when(() => supportChat.watchUnreadChanges()).thenAnswer((_) => const Stream.empty());
    when(() => support.home()).thenThrow(const CommunityException.unauthenticated('not signed in'));
    final cubit = SupportUnreadCubit(support: support, chat: chat, supportChat: supportChat);

    await cubit.start();
    await pumpEventQueue();

    expect(cubit.state, 0);
    await cubit.close();
  });
}
