import 'package:flutter/foundation.dart';

class CommunityLanguage extends ValueNotifier<String?> {
  CommunityLanguage([String? code]) : super(normalize(code));

  static String? normalize(String? code) {
    final value = code?.trim().toLowerCase() ?? '';
    if (value.isEmpty) return null;
    return value == 'en' || value.startsWith('en-') || value.startsWith('en_') ? 'en' : 'id';
  }

  bool set(String? code) {
    final next = normalize(code);
    if (next == value) return false;
    value = next;
    return true;
  }
}
