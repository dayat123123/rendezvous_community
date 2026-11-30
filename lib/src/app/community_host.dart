import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/app/rendezvous_community.dart';

@immutable
class CommunityHost {
  const CommunityHost({this.name = 'OLT', this.source = 'olt', this.linkSchemes = const <String>{}});

  final String name;
  final String source;
  final Set<String> linkSchemes;

  static CommunityHost get current =>
      RendezvousCommunity.isInitialized ? RendezvousCommunity.instance.host : const CommunityHost();

  String get typePrefix => '$source.';

  bool isSource(Object? value) => value == source;

  bool ownsType(Object? type) => type is String && type.startsWith(typePrefix);

  bool acceptsLinkScheme(String scheme) {
    if (linkSchemes.isEmpty) return true;
    final wanted = scheme.toLowerCase();
    return linkSchemes.any((s) => s.toLowerCase() == wanted);
  }

  @override
  bool operator ==(Object other) =>
      other is CommunityHost &&
      other.name == name &&
      other.source == source &&
      setEquals(other.linkSchemes, linkSchemes);

  @override
  int get hashCode => Object.hash(name, source, Object.hashAllUnordered(linkSchemes));

  @override
  String toString() => 'CommunityHost(name: $name, source: $source, linkSchemes: $linkSchemes)';
}

class CommunityHostScope extends InheritedWidget {
  const CommunityHostScope({super.key, required this.host, required super.child});

  final CommunityHost host;

  static CommunityHost of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<CommunityHostScope>()?.host ??
      switch (context.getInheritedWidgetOfExactType<CommunityScope>()?.dependencies) {
        final RendezvousCommunity community => community.host,
        _ => CommunityHost.current,
      };

  @override
  bool updateShouldNotify(CommunityHostScope oldWidget) => host != oldWidget.host;
}

extension CommunityHostContext on BuildContext {
  CommunityHost get communityHost => CommunityHostScope.of(this);
}
