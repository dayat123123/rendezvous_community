import 'package:flutter/widgets.dart';
import 'package:rendezvous_community/src/app/community_host.dart';
import 'package:rendezvous_community/src/features/notifications/domain/entities/app_notification.dart';

class CommunityNotificationDetails {
  const CommunityNotificationDetails({
    required this.notification,
    required this.title,
    required this.icon,
    required this.timeLabel,
    required this.onTap,
    this.snippet,
    this.important = false,
    this.highlight,
    this.host,
  });

  final AppNotification notification;
  final String title;
  final String? highlight;
  final String? snippet;
  final IconData icon;
  final String timeLabel;
  final bool important;
  final VoidCallback onTap;
  final CommunityHost? host;

  bool get isRead => notification.isRead;

  bool get isHost => notification.isFromHost(host ?? CommunityHost.current);
}

class CommunityNotificationIconDetails {
  const CommunityNotificationIconDetails({
    required this.notification,
    required this.icon,
    this.important = false,
    this.size = 40,
    this.host,
  });

  final AppNotification notification;
  final IconData icon;
  final bool important;
  final double size;
  final CommunityHost? host;

  bool get isHost => notification.isFromHost(host ?? CommunityHost.current);

  bool get isRead => notification.isRead;
}

class CommunityNotificationHeaderDetails {
  const CommunityNotificationHeaderDetails({required this.title, required this.unread, this.onMarkAllRead});

  final String title;
  final int unread;
  final VoidCallback? onMarkAllRead;
}

enum CommunityNotificationSection { newer, earlier }

class CommunityNotificationSectionDetails {
  const CommunityNotificationSectionDetails({required this.section, required this.title});

  final CommunityNotificationSection section;
  final String title;
}

enum CommunityNotificationFilter { all, trade }

class CommunityNotificationFilterOption {
  const CommunityNotificationFilterOption({
    required this.value,
    required this.label,
    required this.unread,
    required this.selected,
    this.icon,
  });

  final CommunityNotificationFilter value;
  final String label;
  final int unread;
  final bool selected;
  final IconData? icon;
}

class CommunityNotificationFilterDetails {
  const CommunityNotificationFilterDetails({required this.options, required this.selected, required this.onSelected});

  final List<CommunityNotificationFilterOption> options;
  final CommunityNotificationFilter selected;
  final ValueChanged<CommunityNotificationFilter> onSelected;
}
