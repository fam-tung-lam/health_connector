import 'package:flutter_test/flutter_test.dart';
import 'package:health_connector_core/health_connector_core_internal.dart';
import 'package:health_connector_hk_ios/src/mappers/health_platform_context_mapper.dart';
import 'package:health_connector_hk_ios/src/pigeon/health_connector_hk_ios_api.g.dart';

void main() {
  group(
    'HealthPlatformContextDtoToDomain',
    () {
      test(
        'maps the iOS version and usage declarations from the channel',
        () {
          // Given
          final dto = HealthPlatformContextDto(
            majorVersion: 18,
            minorVersion: 2,
            patchVersion: 1,
            healthKitUsageDescriptions: [
              HealthKitUsageDescriptionDto.update,
              HealthKitUsageDescriptionDto.share,
            ],
          );

          // When
          const codec = HealthConnectorHKIOSApi.pigeonChannelCodec;
          final snapshot = codec.decodeMessage(codec.encodeMessage(dto));
          final result = (snapshot! as HealthPlatformContextDto).toDomain();

          // Then
          expect(result.version, const IOSVersion(18, 2, 1));
          expect(result.healthKitUsageDescriptions, [
            HealthKitUsageDescription.update,
            HealthKitUsageDescription.share,
          ]);
          expect(
            result.healthKitUsageDescriptions.clear,
            throwsUnsupportedError,
          );
        },
      );
    },
  );
}
