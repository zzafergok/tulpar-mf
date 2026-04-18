import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_config.dart';
import '../models/app_version_config.dart';
import '../network/network_providers.dart';

part 'version_service.g.dart';

@riverpod
VersionService versionService(Ref ref) {
  return VersionService(ref.watch(dioProvider), ref.watch(appConfigProvider));
}

class VersionService {
  VersionService(this._dio, this._config);

  final Dio _dio;
  final AppConfig _config;

  Future<AppVersionConfig?> getVersionConfig() async {
    final url = _config.versionConfigUrl.trim();
    if (url.isEmpty) return null;

    try {
      final response = await _dio.get<dynamic>(url);
      final data = response.data;

      if (data is Map<String, dynamic>) {
        return AppVersionConfig.fromJson(data);
      }

      if (data is Map) {
        return AppVersionConfig.fromJson(Map<String, dynamic>.from(data));
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  Future<String> getCurrentVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  Future<String> getCurrentVersionLabel() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return buildVersionLabel(
      version: packageInfo.version,
      buildNumber: packageInfo.buildNumber,
    );
  }

  String buildVersionLabel({
    required String version,
    required String buildNumber,
  }) {
    final normalizedVersion = version.trim();
    final normalizedBuildNumber = buildNumber.trim();

    if (normalizedBuildNumber.isEmpty ||
        normalizedVersion.endsWith('+$normalizedBuildNumber')) {
      return normalizedVersion;
    }

    return '$normalizedVersion+$normalizedBuildNumber';
  }

  bool isUpdateRequired({
    required AppVersionConfig config,
    required String currentVersion,
  }) {
    return config.forceUpdate ||
        compareVersions(config.minVersion, currentVersion) > 0;
  }

  bool isUpdateAvailable({
    required AppVersionConfig config,
    required String currentVersion,
  }) {
    return compareVersions(config.latestVersion, currentVersion) > 0;
  }

  /// Compares semantic version strings.
  ///
  /// Returns 1 when [v1] is newer than [v2], -1 when older, and 0 when equal.
  int compareVersions(String v1, String v2) {
    final left = _normalizeVersion(v1);
    final right = _normalizeVersion(v2);
    final segmentCount = left.length > right.length
        ? left.length
        : right.length;

    for (var index = 0; index < segmentCount; index++) {
      final leftPart = index < left.length ? left[index] : 0;
      final rightPart = index < right.length ? right[index] : 0;

      if (leftPart > rightPart) return 1;
      if (leftPart < rightPart) return -1;
    }

    return 0;
  }

  List<int> _normalizeVersion(String version) {
    return version
        .trim()
        .split('.')
        .map((segment) => int.tryParse(segment) ?? 0)
        .toList(growable: false);
  }
}
