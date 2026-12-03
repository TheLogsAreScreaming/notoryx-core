import 'dart:convert';

import 'package:http/http.dart' as http;

/// Where releases are published. Public: no account or token needed.
const releasesApiUrl =
    'https://gitlab.com/api/v4/projects/notoryx1%2Fnotoryx-core-releases/releases?per_page=20';

/// A version such as `10.1.0` or `10.1.0-rc.36`. Any build number after
/// `+` is ignored. A full release sorts after its own release candidates.
class AppVersion implements Comparable<AppVersion> {
  const AppVersion(this.major, this.minor, this.patch, [this.rc]);

  final int major;
  final int minor;
  final int patch;

  /// The release candidate number, or null for a full release.
  final int? rc;

  static final _pattern = RegExp(
    r'^v?(\d+)\.(\d+)\.(\d+)(?:-rc\.(\d+))?(?:\+\d+)?$',
  );

  /// Null when [text] isn't a version this app publishes.
  static AppVersion? tryParse(String text) {
    final m = _pattern.firstMatch(text.trim());
    if (m == null) return null;
    return AppVersion(
      int.parse(m[1]!),
      int.parse(m[2]!),
      int.parse(m[3]!),
      m[4] == null ? null : int.parse(m[4]!),
    );
  }

  @override
  int compareTo(AppVersion other) {
    for (final (a, b) in [
      (major, other.major),
      (minor, other.minor),
      (patch, other.patch),
    ]) {
      if (a != b) return a.compareTo(b);
    }
    if (rc == other.rc) return 0;
    if (rc == null) return 1;
    if (other.rc == null) return -1;
    return rc!.compareTo(other.rc!);
  }

  bool operator >(AppVersion other) => compareTo(other) > 0;

  @override
  String toString() => '$major.$minor.$patch${rc == null ? '' : '-rc.$rc'}';
}

/// What a check found.
sealed class UpdateCheckResult {
  const UpdateCheckResult();
}

class UpToDate extends UpdateCheckResult {
  const UpToDate();
}

class UpdateAvailable extends UpdateCheckResult {
  const UpdateAvailable(this.version, this.pageUrl);
  final AppVersion version;

  /// The release page with the downloads.
  final Uri pageUrl;
}

class UpdateCheckFailed extends UpdateCheckResult {
  const UpdateCheckFailed();
}

/// Asks the public releases list for the newest version, only when the
/// person taps Check for updates. Nothing about the phone or radio is sent.
class UpdateCheckService {
  UpdateCheckService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<UpdateCheckResult> check(String installedVersion) async {
    final installed = AppVersion.tryParse(installedVersion);
    if (installed == null) return const UpdateCheckFailed();
    try {
      final res = await _client
          .get(Uri.parse(releasesApiUrl))
          .timeout(const Duration(seconds: 15));
      if (res.statusCode != 200) return const UpdateCheckFailed();
      return newestFrom(jsonDecode(res.body), installed);
    } catch (_) {
      return const UpdateCheckFailed();
    }
  }

  /// The newest release in a releases API [body] compared with [installed].
  static UpdateCheckResult newestFrom(Object? body, AppVersion installed) {
    if (body is! List) return const UpdateCheckFailed();
    AppVersion? best;
    Uri? bestPage;
    for (final release in body) {
      if (release is! Map || release['upcoming_release'] == true) continue;
      final tag = release['tag_name'];
      final version = tag is String ? AppVersion.tryParse(tag) : null;
      if (version == null) continue;
      if (best == null || version > best) {
        best = version;
        final links = release['_links'];
        final self = links is Map ? links['self'] : null;
        bestPage = self is String
            ? Uri.tryParse(self)
            : Uri.parse(
                'https://gitlab.com/notoryx1/notoryx-core-releases/-/releases/$tag',
              );
      }
    }
    if (best == null || bestPage == null) return const UpdateCheckFailed();
    return best > installed
        ? UpdateAvailable(best, bestPage)
        : const UpToDate();
  }
}
