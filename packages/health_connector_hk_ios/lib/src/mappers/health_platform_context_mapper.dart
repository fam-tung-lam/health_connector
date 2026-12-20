import 'package:health_connector_core/health_connector_core_internal.dart';
import 'package:health_connector_hk_ios/src/pigeon/health_connector_hk_ios_api.g.dart';
import 'package:meta/meta.dart' show internal;

/// Maps an iOS health platform context DTO to the domain model.
@sinceV3_16_0
@internal
extension HealthPlatformContextDtoToDomain on HealthPlatformContextDto {
  /// Converts this DTO to an [IOSHealthPlatformContext].
  IOSHealthPlatformContext toDomain() => IOSHealthPlatformContext(
    version: IOSVersion(majorVersion, minorVersion, patchVersion),
    healthKitUsageDescriptions: List.unmodifiable(
      healthKitUsageDescriptions.map(
        (description) => switch (description) {
          HealthKitUsageDescriptionDto.share => HealthKitUsageDescription.share,
          HealthKitUsageDescriptionDto.update =>
            HealthKitUsageDescription.update,
        },
      ),
    ),
  );
}
