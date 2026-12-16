import 'package:health_connector_core/src/annotations/annotations.dart';

/// A HealthKit usage description an iOS app can declare in `Info.plist`.
///
/// {@category Permissions}
@sinceV3_15_0
enum HealthKitUsageDescription {
  /// The usage description for reading from HealthKit.
  @sinceV3_15_0
  share('NSHealthShareUsageDescription'),

  /// The usage description for writing to HealthKit.
  @sinceV3_15_0
  update('NSHealthUpdateUsageDescription')
  ;

  const HealthKitUsageDescription(this.infoPlistKey);

  /// The iOS app's `Info.plist` key for this usage description.
  @sinceV3_15_0
  final String infoPlistKey;
}
