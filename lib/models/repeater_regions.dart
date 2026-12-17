import 'dart:convert';

/// The region that stands for messages without a region.
const unscopedRegion = '*';

/// A repeater's reply is cut somewhere past this many bytes (160 in the
/// firmware, about 153 once the companion radio has framed it), so a reply
/// this long may be missing its end.
const _maybeCutBytes = 150;

bool _maybeCut(String reply) => utf8.encode(reply).length >= _maybeCutBytes;

/// One region a repeater carries.
class RepeaterRegion {
  const RepeaterRegion({
    required this.name,
    required this.depth,
    required this.floodAllowed,
    this.isHome = false,
  });

  final String name;

  /// 0 for [unscopedRegion], 1 for the regions right under it, and so on.
  final int depth;
  final bool floodAllowed;
  final bool isHome;

  bool get isUnscoped => name == unscopedRegion;

  RepeaterRegion withFlood(bool allowed) => RepeaterRegion(
    name: name,
    depth: depth,
    floodAllowed: allowed,
    isHome: isHome,
  );
}

/// What a repeater said about its regions.
class RepeaterRegionList {
  const RepeaterRegionList(
    this.regions, {
    required this.complete,
    this.outOfPlace = false,
  });

  final List<RepeaterRegion> regions;

  /// False when the reply was cut off, so regions may be missing.
  final bool complete;

  /// Some regions came without their place in the tree.
  final bool outOfPlace;

  /// Adds regions missing from a cut-off tree, from the replies to
  /// `region list allowed` and `region list denied`.
  RepeaterRegionList merge(String? allowedReply, String? deniedReply) {
    final allowed = _parseNames(allowedReply);
    final denied = _parseNames(deniedReply);
    final known = {for (final r in regions) r.name};
    final extra = [
      for (final (list, flood) in [(allowed, true), (denied, false)])
        for (final name in list.names)
          if (known.add(name))
            RepeaterRegion(name: name, depth: 1, floodAllowed: flood),
    ];
    return RepeaterRegionList(
      [...regions, ...extra],
      complete: allowed.complete && denied.complete,
      outOfPlace: extra.isNotEmpty,
    );
  }
}

/// Reads the reply to `region`: one region per line, indented one space per
/// level, with `^` after the home region and ` F` when flooding is allowed.
/// Null when the reply isn't a region tree.
RepeaterRegionList? parseRepeaterRegions(String reply) {
  final text = reply.replaceAll('\r', '');
  final lines = text.split('\n');
  // Every full line ends in a newline, so what follows the last one was cut.
  // Half a name could match a different region, so it is dropped.
  final tail = lines.removeLast();
  final regions = <RepeaterRegion>[];
  for (final line in lines) {
    if (line.trim().isEmpty) continue;
    final depth = line.length - line.trimLeft().length;
    var name = line.trim();
    final flood = name.endsWith(' F');
    if (flood) name = name.substring(0, name.length - 2).trimRight();
    final home = name.endsWith('^');
    if (home) name = name.substring(0, name.length - 1);
    if (name.startsWith('#')) name = name.substring(1);
    if (name.isEmpty || name.contains(' ')) return null;
    regions.add(
      RepeaterRegion(
        name: name,
        depth: depth,
        floodAllowed: flood,
        isHome: home,
      ),
    );
  }
  if (regions.isEmpty || !regions.first.isUnscoped) return null;
  return RepeaterRegionList(
    regions,
    complete: tail.trim().isEmpty && !_maybeCut(text),
  );
}

({List<String> names, bool complete}) _parseNames(String? reply) {
  final text = reply?.trim() ?? '';
  if (text.isEmpty || text.toLowerCase().startsWith('err')) {
    return (names: const [], complete: false);
  }
  if (text == '-none-') return (names: const [], complete: true);
  final names = [for (final n in text.split(',')) n.trim()];
  final cut = _maybeCut(text);
  if (cut) names.removeLast();
  return (
    names: [
      for (final n in names)
        if (n.isNotEmpty && !n.contains(' ')) n,
    ],
    complete: !cut,
  );
}

/// The command that turns flooding for [name] on or off.
String regionFloodCommand(String name, {required bool allow}) =>
    'region ${allow ? 'allowf' : 'denyf'} $name';
