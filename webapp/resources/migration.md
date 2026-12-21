# Migration guides

Health Connector SDK follows semantic versioning. Major releases contain
breaking changes, while minor releases may add replacement APIs and deprecate
older ones before the next major release removes them.

## v3.15.x → v3.16.0

**Breaking change:** iOS usage-description validation now occurs when requesting
permissions or performing operations that need the descriptions. Handle
`ConfigurationException` with `HealthConnectorErrorCode.permissionNotDeclared`
at those call sites. Read-only apps may omit `NSHealthUpdateUsageDescription`.

Use `connector.healthPlatformContext` to access the snapshot captured at
connector creation. It includes the Android API level and SDK Extension
versions or the iOS version and HealthKit usage description declarations.

| Deprecated API | Replacement |
|---|---|
| `connector.operatingSystemInfo` | `connector.healthPlatformContext` |
| `OperatingSystemInfo` | `HealthPlatformContext` |
| `AndroidOperatingSystemInfo` | `AndroidHealthPlatformContext` |
| `IOSOperatingSystemInfo` | `IOSHealthPlatformContext` |

The deprecated getter and type aliases remain available throughout the 3.x
series and will be removed in 4.0.0. Continue using `getSupportStatusFor()`
for runtime platform support checks.

[Read the full migration guide](https://github.com/fam-tung-lam/health_connector/blob/main/docs/guides/migration_guides/migration-guide-v3.15.x-to-v3.16.0.md)
for the HealthKit configuration, pagination, and synchronization changes.

## v3.11.x → v3.12.0

No API migration is required. Version 3.12.0 adds
[`aggregateActiveEnergyBurnedFor`](/guide/tasks/aggregate#active-energy-for-a-saved-workout)
for saved exercise sessions and fixes historical daylight saving time when
reading HealthKit records.

Android apps using workout energy need both exercise-session and active-energy
read permissions. iOS apps need workout read access.

## v3.10.x → v3.11.0

Platform support is now represented by requirements and resolved against the
device snapshot captured by `HealthConnector.create()`.

Replace direct platform-list checks:

```dart
// Before
final supported = dataType.supportedHealthPlatforms.contains(
  connector.healthPlatform,
);

// After
final status = connector.getSupportStatusFor(
  dataType.healthPlatformRequirements,
);
final supported = status.isSupported;
```

Replace `exerciseType.isSupportedOnPlatform(connector.healthPlatform)` with
`connector.getSupportStatusFor(exerciseType.healthPlatformRequirements)`. The
old members remain available but deprecated until 4.0.0.

Check a record's `dataType`, a permission's data type or feature, or
`ExerciseSessionSegmentEvent.extendedFieldsRequirements` for Extension 21
fields. `getSupportStatusFor()` accepts the requirements list directly.

In 3.11.0, `connector.operatingSystemInfo` exposes the immutable Android API and
SDK Extension snapshot or iOS semantic version. Use `connector.healthPlatformContext`
from 3.16.0 onward.

New public APIs in 3.11.0 include:

- `HealthDataType.appleStandHour` for reading and sum-aggregating Apple
  Stand Hour records on HealthKit;
- `ExerciseSessionSegmentEvent.setIndex` and
  `.rateOfPerceivedExertion` for Health Connect SDK Extension 21 devices; and
- `ExerciseSessionSegmentEvent.extendedFieldsRequirements` for checking the
  runtime support shared by `weight`, `setIndex`, and
  `rateOfPerceivedExertion`.

## v2.x.x → v3.0.0

**Difficulty: moderate · roughly 30 minutes for a typical app**

[Read the full guide →](https://github.com/fam-tung-lam/health_connector/blob/main/docs/guides/migration_guides/migration-guide-v2.x.x-to-v3.0.0.md)

| Breaking change | What it affects |
|---|---|
| Logging system redesign | `HealthConnectorLoggerConfig` and log processors replace the previous logging setup |
| API renaming | The largest section — many method and type names changed |
| Health record property types | Properties moved to typed measurement units |
| Meal type unification | One `MealType` vocabulary across platforms |
| Metadata constructor changes | `Metadata.manualEntry()` / `Metadata.automaticallyRecorded()` |
| Exception hierarchy & error handling | Typed exceptions carrying `HealthConnectorErrorCode` |

New in v3.0.0: the [incremental sync API](/guide/tasks/synchronize), [record sorting](/guide/tasks/read#sort-by-time), and `HealthDataTypeCategory`.

## v1.x.x → v2.0.0

**Difficulty: moderate · roughly 15–30 minutes for a typical app**

[Read the full guide →](https://github.com/fam-tung-lam/health_connector/blob/main/docs/guides/migration_guides/migration-guide-v1.x.x-to-v2.0.0.md)

| Breaking change | What it affects |
|---|---|
| Delete records API redesign | Delete requests are now built from a `HealthDataType` |
| Read records method rename | Method naming aligned with the rest of the API |
| Error code changes | Codes renamed and regrouped |
| Aggregate response type | Aggregates return typed results |
| Update record return type | Return value simplified |

New in v2.0.0: individual permission status checks, batch updates (Android), activity-specific distance types (iOS), speed data types, and exercise session support.

## Upgrading within a major version

Minor and patch releases may include behavioral fixes that require changes to
error handling. Refer to the version-specific migration notes. Note two build
and runtime requirements introduced along the way:

- **v3.9.0+** requires `compileSdkExtension 19` in your Android Gradle configuration, because it builds against Health Connect 1.2.0-alpha03. See [Requirements](/reference/requirements#android-build-configuration).
- **`ExerciseSessionSegmentEvent.weight`, `.setIndex`, and
  `.rateOfPerceivedExertion`** require the device's Health Connect Mainline
  module to be at SDK Extension 21, checked at runtime. See
  [Annotations](/reference/annotations#exercise-segment-weight-and-sdk-extension-21).

The [changelog](https://pub.dev/packages/health_connector/changelog) lists every release.

<NextSteps
  :links="[
    { text: 'Requirements', link: '/reference/requirements', description: 'Version floors for the current release.' },
    { text: 'Changelog', link: 'https://pub.dev/packages/health_connector/changelog', description: 'Every release, on pub.dev.' },
    { text: 'API cheat sheet', link: '/reference/api-cheat-sheet', description: 'The current API surface after migrating.' },
  ]"
/>
