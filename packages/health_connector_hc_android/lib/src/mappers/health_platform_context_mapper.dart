import 'package:health_connector_core/health_connector_core_internal.dart';
import 'package:health_connector_hc_android/src/pigeon/health_connector_hc_android_api.g.dart';
import 'package:meta/meta.dart' show internal;

/// Maps an Android SDK Extension DTO to the domain model.
@sinceV3_11_0
@internal
extension AndroidSDKExtensionVersionDtoToDomain
    on AndroidSDKExtensionVersionDto {
  /// Converts this DTO to an [AndroidSDKExtensionVersion].
  AndroidSDKExtensionVersion toDomain() => AndroidSDKExtensionVersion(
    androidApiLevel: androidApiLevel,
    extensionVersion: extensionVersion,
  );
}

/// Maps an Android health platform context DTO to the domain model.
@sinceV3_16_0
@internal
extension HealthPlatformContextDtoToDomain on HealthPlatformContextDto {
  /// Converts this DTO to an [AndroidHealthPlatformContext].
  AndroidHealthPlatformContext toDomain() => AndroidHealthPlatformContext(
    apiLevel: apiLevel,
    sdkExtensionVersions: List.unmodifiable(
      sdkExtensionVersions.map((version) => version.toDomain()),
    ),
  );
}
