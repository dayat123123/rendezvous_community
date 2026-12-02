class RoomPreview {
  const RoomPreview({
    required this.roomId,
    this.lastMessageAt,
    this.lastMessagePreview,
    this.lastMessageSenderId,
    this.lastMessageKind,
    this.lastMessagePayload,
    this.unreadCount = 0,
  });

  final String roomId;
  final DateTime? lastMessageAt;
  final String? lastMessagePreview;
  final String? lastMessageSenderId;
  final String? lastMessageKind;
  final Map<String, Object?>? lastMessagePayload;
  final int unreadCount;
}

class RoomPreviewPage {
  const RoomPreviewPage(this.previews, {this.pollInterval});

  final List<RoomPreview> previews;
  final Duration? pollInterval;
}
