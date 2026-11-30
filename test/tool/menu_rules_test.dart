import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/source_files.dart';

const _shared = 'lib/src/shared/presentation/widgets/community_menu.dart';

final _raw = RegExp(
  r'\b(PopupMenuButton|PopupMenuItem|CheckedPopupMenuItem|DropdownButton|DropdownButtonFormField|DropdownMenu|showMenu)\s*[<(]',
);

void main() {
  test('every popup menu and dropdown goes through the shared community menu', () {
    final root = Directory.current;
    final offenders = <String>[];
    for (final file in handwrittenDartFiles(root)) {
      final path = relativePath(root, file).replaceAll(r'\', '/');
      if (!path.startsWith('lib/') || path == _shared) continue;
      final lines = file.readAsLinesSync();
      for (final (index, line) in lines.indexed) {
        if (_raw.hasMatch(line)) offenders.add('$path:${index + 1}: ${line.trim()}');
      }
    }
    expect(offenders, isEmpty, reason: 'use CommunityPopupMenuButton and communityMenuItem');
  });
}
