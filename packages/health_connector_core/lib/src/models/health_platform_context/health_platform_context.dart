import 'package:health_connector_core/src/annotations/annotations.dart';
import 'package:health_connector_core/src/models/health_platform_context/android_sdk_extension_version.dart';
import 'package:health_connector_core/src/models/health_platform_context/health_kit_usage_description.dart';
import 'package:health_connector_core/src/models/health_platform_context/ios_version.dart';
import 'package:meta/meta.dart' show immutable;

/// Health platform environment and app configuration captured during creation.
///
/// {@category Core API}
@sinceV3_16_0
sealed class HealthPlatformContext {
  /// Creates a health platform context snapshot.
  const HealthPlatformContext();
}

/// Android API level and SDK Extension versions captured during creation.
///
/// {@category Core API}
@sinceV3_16_0
@immutable
final class AndroidHealthPlatformContext extends HealthPlatformContext {
  /// Creates an Android health platform context.
  const AndroidHealthPlatformContext({
    required this.apiLevel,
    required this.sdkExtensionVersions,
  });

  /// The device's `Build.VERSION.SDK_INT` value.
  final int apiLevel;

  /// Extension tracks present on the device, sorted by Android API level.
  ///
  /// This list is empty below Android API level 30.
  final List<AndroidSDKExtensionVersion> sdkExtensionVersions;

  /// Returns the extension version for [androidApiLevel].
  ///
  /// Returns `0` when the device does not have that extension track.
  int extensionVersionOf(int androidApiLevel) {
    for (final version in sdkExtensionVersions) {
      if (version.androidApiLevel == androidApiLevel) {
        return version.extensionVersion;
      }
    }

    return 0;
  }

  @override
  String toString() =>
      'AndroidHealthPlatformContext('
      'apiLevel: $apiLevel, '
      'sdkExtensionVersions: $sdkExtensionVersions)';
}

/// iOS version and HealthKit app configuration captured during creation.
///
/// {@category Core API}
@sinceV3_16_0
@immutable
final class IOSHealthPlatformContext extends HealthPlatformContext {
  /// Creates an iOS health platform context.
  const IOSHealthPlatformContext({
    required this.version,
    this.healthKitUsageDescriptions = const [],
  });

  /// The device's iOS version.
  final IOSVersion version;

  /// The non-empty HealthKit usage descriptions declared by the app.
  ///
  /// The SDK captures an unmodifiable list when creating the connector.
  ///
  /// {@category Permissions}
  @sinceV3_15_0
  final List<HealthKitUsageDescription> healthKitUsageDescriptions;

  @override
  String toString() => 'IOSHealthPlatformContext(version: $version)';
}

/// Deprecated alias for [HealthPlatformContext].
@sinceV3_11_0
@Deprecated('Use HealthPlatformContext instead. Will be removed in 4.0.0.')
typedef OperatingSystemInfo = HealthPlatformContext;

/// Deprecated alias for [AndroidHealthPlatformContext].
@sinceV3_11_0
@Deprecated(
  'Use AndroidHealthPlatformContext instead. Will be removed in 4.0.0.',
)
typedef AndroidOperatingSystemInfo = AndroidHealthPlatformContext;

/// Deprecated alias for [IOSHealthPlatformContext].
@sinceV3_11_0
@Deprecated('Use IOSHealthPlatformContext instead. Will be removed in 4.0.0.')
typedef IOSOperatingSystemInfo = IOSHealthPlatformContext;
