# Migrate from Health Connector 3.15.x to 3.16.0

## HealthKit usage descriptions

On iOS, `HealthConnector.create()` no longer validates both HealthKit usage
descriptions in `Info.plist`. The SDK checks the required descriptions when you
request permissions or perform a HealthKit operation. A missing or blank
description throws `ConfigurationException` with the error code
`HealthConnectorErrorCode.permissionNotDeclared`.

Declare `NSHealthShareUsageDescription` for read access and
`NSHealthUpdateUsageDescription` for write access. Read-only apps can omit the
write description. Apps that read and write still require both descriptions.

Move configuration-error handling from connector creation to the operations
that require the descriptions. For example, handle the error when requesting
permissions:

```dart
try {
  await connector.requestPermissions(permissions);
} on ConfigurationException catch (error) {
  // Report the missing or blank Info.plist key to the developer.
  print(error.message);
}
```

Correct the missing declaration in `Info.plist` and rebuild the app. A runtime
permission request cannot supply a missing usage description.

## Health platform context

Use the replacement getter and types for the platform snapshot captured by
`HealthConnector.create()`.

| Deprecated API | Replacement |
| --- | --- |
| `connector.operatingSystemInfo` | `connector.healthPlatformContext` |
| `OperatingSystemInfo` | `HealthPlatformContext` |
| `AndroidOperatingSystemInfo` | `AndroidHealthPlatformContext` |
| `IOSOperatingSystemInfo` | `IOSHealthPlatformContext` |

The deprecated facade getter and type aliases remain available until 4.0.0.
Custom implementations or direct consumers of the internal platform clients
must use the renamed `healthPlatformContext` getter.

On iOS, `IOSHealthPlatformContext.healthKitUsageDescriptions` contains the
non-empty usage descriptions declared by the app as `HealthKitUsageDescription`
enum values.

## HealthKit pagination and synchronization

Restart any in-progress paginated HealthKit reads when upgrading because
`readRecords()` now derives its page tokens from the native sample start date
instead of the record DTO timestamp. The initial synchronization call without
a sync token now establishes a checkpoint after existing samples and deletions,
returning an empty result with a token for subsequent changes.
