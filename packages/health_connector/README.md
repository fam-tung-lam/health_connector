# health_connector

<p align="center">
  <a title="Pub" href="https://pub.dev/packages/health_connector"><img alt="Pub Version" src="https://img.shields.io/pub/v/health_connector.svg?style=popout"/></a>
  <a href="https://github.com/fam-tung-lam/health_connector/actions"><img alt="CI" src="https://github.com/fam-tung-lam/health_connector/actions/workflows/ci-health-connector.yaml/badge.svg"/></a>
  <a title="Pub Points" href="https://pub.dev/packages/health_connector/score"><img alt="Pub Points" src="https://img.shields.io/pub/points/health_connector?color=2E8B57&label=pub%20points"/></a>
  <a href="https://github.com/fam-tung-lam/health_connector">
    <img src="https://img.shields.io/github/stars/fam-tung-lam/health_connector.svg?style=flat&logo=github&colorB=deeppink&label=stars"
      alt="Stars on Github">
  </a>
  <a href="https://github.com/Solido/awesome-flutter#standard">
    <img src="https://img.shields.io/badge/awesome-flutter-blue.svg?longCache=true" alt="Awesome Flutter">
  </a>
  <img alt="Platform" src="https://img.shields.io/badge/platform-iOS%20%7C%20Android-blue"/>
  <a title="License" href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-blue.svg"/></a>
  <a title="Melos" href="https://github.com/invertase/melos"><img alt="Melos" src="https://img.shields.io/badge/maintained%20with-melos-f700ff.svg"/></a>
</p>

**Production-grade Flutter health SDK for iOS HealthKit and Android Health
Connect.** Access **143 typed health data types** with compile-time type safety,
incremental data synchronization, and privacy-first architecture.

For maintained installation guides, platform configuration, and task recipes,
see the [Health Connector SDK website](https://health-connector.phamtunglam.com/).
Use its searchable [supported health data type catalog](https://health-connector.phamtunglam.com/reference/health-data-types)
to check platform availability and capabilities.

## Table of Contents

- [See It In Action](#see-it-in-action--interactive-toolbox-demo)

- [Quick Start](#quick-start)
  - [Requirements](#requirements)
  - [Installation](#installation)
  - [Platform Setup](#platform-setup)
  - [Quick Demo](#quick-demo)

- [Usage](#usage)
  - [Manage Permissions](#manage-permissions)
  - [Manage Features](#manage-features)
  - [Read Data](#read-data)
  - [Write Data](#write-data)
  - [Delete Data](#delete-data)
  - [Update Data](#update-data)
  - [Aggregate Data](#aggregate-data)
  - [Synchronize Data](#synchronize-data)
  - [Exercise Session Routes](#exercise-session-routes)

- [Handle Error](#handle-error)

- [Logging](#logging)

- [Annotations and runtime requirements](#annotations-and-runtime-requirements)

- [References](#references)
  - [SDK Website](#sdk-website)
  - [Contributing](#contributing)
  - [License](#license)

<!-- #region webapp-toolbox -->

## See It In Action — Interactive Toolbox Demo

**See what's possible.** The Health Connector SDK Toolbox showcases the full
power of the SDK with live, interactive demonstrations running on both iOS
and Android.

<div align="center">
  <table>
    <thead>
      <tr>
        <th>Manage Permissions</th>
        <th>Read Data</th>
        <th>Write Data</th>
        <th>Delete Data</th>
        <th>Aggregate Data</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><img alt="Permission Request" src="../../docs/assets/videos/ios_request_permissions_demo.gif" width="160"/></td>
        <td><img alt="Read Data" src="../../docs/assets/videos/ios_read_health_records_demo.gif" width="160"/></td>
        <td><img alt="Write Data" src="../../docs/assets/videos/ios_write_health_record_demo.gif" width="160"/></td>
        <td><img alt="Delete Data" src="../../docs/assets/videos/ios_delete_health_records_demo.gif" width="160"/></td>
        <td><img alt="Aggregate Data" src="../../docs/assets/videos/ios_aggregate_health_data_demo.gif" width="160"/></td>
      </tr>
      <tr>
        <td><img alt="Permission Request" src="../../docs/assets/videos/android_request_permissions_demo.gif" width="160"/></td>
        <td><img alt="Read Data" src="../../docs/assets/videos/android_read_health_records_demo.gif" width="160"/></td>
        <td><img alt="Write Data" src="../../docs/assets/videos/android_write_health_record_demo.gif" width="160"/></td>
        <td><img alt="Delete Data" src="../../docs/assets/videos/android_delete_health_records_demo.gif" width="160"/></td>
        <td><img alt="Aggregate Data" src="../../docs/assets/videos/android_aggregate_health_data_demo.gif" width="160"/></td>
      </tr>
    </tbody>
  </table>
</div>

### Install the Toolbox

The iOS app is available free on the App Store. Use it to explore the SDK on a
real device without first creating a Flutter project:

[Download Health Connector Toolbox on the App Store](https://apps.apple.com/us/app/health-connector-toolbox/id6803127460)

> **Android:** The Google Play release is in progress and coming soon. Until it
> is available, run the Android version from source.

### Run from Source

```bash
git clone https://github.com/fam-tung-lam/health_connector.git
cd health_connector/examples/health_connector_toolbox
flutter pub get && flutter run
```

> **Note:** The toolbox app demonstrates and manually tests SDK features. It is
> not a reference architecture for production apps.

<!-- #endregion webapp-toolbox -->

<!-- #region webapp-getting-started -->

## Quick Start

### Requirements

| Component   | Requirements                                        |
|-------------|-----------------------------------------------------|
| **Flutter** | • SDK: ≥3.38.0<br>• Dart: ≥3.10.0                   |
| **Android** | • OS: API 26+<br>• Languages: Kotlin 2.1.0, Java 17 |
| **iOS**     | • OS: ≥15.0<br>• Language: Swift 5.9                |

> **Upgrading is Easy:**
>
> - *Flutter 3.38.0* ships *Dart 3.10.0*, so upgrading from *Flutter 3.35.x* is a toolchain bump
> rather than a code change. One Flutter upgrade satisfies both the Flutter and the Dart floor.
>
> - *Swift 5.9* has great backward compatibility up to *Swift 5.0*, and *Kotlin 2.1* up to *Kotlin 2.0*.
> Migration is very straightforward — simply update version in your build configuration files. *No changes to
> your existing native code are required.*

### Installation

```bash
flutter pub add health_connector
```

Or add manually to `pubspec.yaml`:

```yaml
dependencies:
  health_connector: [ latest_version ]
```

### Platform Setup

#### Android Health Connect Setup

##### Step 1: Update AndroidManifest.xml

Update `android/app/src/main/AndroidManifest.xml`:

```xml

<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application>
        <!-- Your existing configuration -->

        <!-- Health Connect intent filter for showing permissions rationale -->
        <activity-alias android:name="ViewPermissionUsageActivity" android:exported="true"
            android:targetActivity=".MainActivity"
            android:permission="android.permission.START_VIEW_PERMISSION_USAGE">
            <intent-filter>
                <action android:name="androidx.health.ACTION_SHOW_PERMISSIONS_RATIONALE" />
            </intent-filter>
        </activity-alias>
    </application>

    <!-- Declare Health Connect permissions for each data type you use -->

    <!-- Read permissions -->
    <uses-permission android:name="android.permission.health.READ_STEPS" />
    <uses-permission android:name="android.permission.health.READ_WEIGHT" />
    <uses-permission android:name="android.permission.health.READ_HEART_RATE" />
    <!-- Add more read permissions... -->

    <!-- Write permissions -->
    <uses-permission android:name="android.permission.health.WRITE_STEPS" />
    <uses-permission android:name="android.permission.health.WRITE_WEIGHT" />
    <uses-permission android:name="android.permission.health.WRITE_HEART_RATE" />
    <!-- Add more write permissions... -->

    <!-- Feature permissions -->
    <uses-permission android:name="android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND" />
    <uses-permission android:name="android.permission.health.READ_HEALTH_DATA_HISTORY" />
    <!-- Add more feature permissions... -->
</manifest>
```

> **Important**: You must declare a permission for *each* health data type and feature your app accesses.
> See the [Health Connect data types list](https://developer.android.com/health-and-fitness/guides/health-connect/plan/data-types)
> for all available permissions.

##### Step 2: Update MainActivity (Android 14+)

This SDK uses the modern `registerForActivityResult` API when requesting permissions from Health
Connect. For this to work correctly, your app's `MainActivity` must extend `FlutterFragmentActivity`
instead of `FlutterActivity`.

Update `android/app/src/main/kotlin/.../MainActivity.kt`:

```kotlin
package com.example.yourapp

import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity : FlutterFragmentActivity() {
    // Your existing code
}
```

##### Step 3: Enable AndroidX

Health Connect is built on AndroidX libraries. `android.useAndroidX=true`
enables AndroidX support, and `android.enableJetifier=true` automatically
migrates third-party libraries to use AndroidX.

Update `android/gradle.properties`:

```properties
# Your existing configuration
android.enableJetifier=true
android.useAndroidX=true
```

##### Step 4: Set Minimum Android Version

Health Connect requires Android 8.0 (API 26) or higher.

Update `android/app/build.gradle`:

```groovy
android {
    // Your existing configuration

    defaultConfig {
        // Your existing configuration

        minSdkVersion 26  // Required for Health Connect
    }
}
```

##### Step 5: Set `compileSdkExtension` (Health Connector SDK v3.9.0+)

Health Connector SDK **v3.9.0** requires SDK Extension level 19, as it is required by Google Health Connect SDK **1.2.0-alpha03**.

Update `android/app/build.gradle` (Groovy DSL) or `android/app/build.gradle.kts` (Kotlin DSL):

**Groovy DSL (`build.gradle`)**:

```groovy
android {
    // Your existing configuration

    compileSdkExtension 19  // Required from Health Connector SDK v3.9.0 (Health Connect 1.2.0-alpha03)
}
```

**Kotlin DSL (`build.gradle.kts`)**:

```kotlin
android {
    // Your existing configuration

    compileSdkExtension = 19  // Required from Health Connector SDK v3.9.0 (Health Connect 1.2.0-alpha03)
}
```

> **Important**: `compileSdkExtension 19` is a **compile-time** requirement for the Health Connect
> SDK 1.2.0-alpha03. In addition, writing a non-null
> `ExerciseSessionSegmentEvent.weight`, `.setIndex`, or
> `.rateOfPerceivedExertion` performs a **runtime** device capability check. If
> the device's Health Connect Mainline module is below SDK Extension 21, an
> `UnsupportedOperationException` is thrown with a descriptive message. Check
> `ExerciseSessionSegmentEvent.extendedFieldsRequirements` before writing. See
> [Exercise Segment Extended Fields and SDK Extension 21](https://health-connector.phamtunglam.com/reference/annotations#exercise-segment-weight-and-sdk-extension-21)
> for details.

#### iOS HealthKit Setup

##### Step 1: Configure Xcode

1. Open your project in Xcode (`ios/Runner.xcworkspace`)
2. Select your app target
3. In **General** tab → Set **Minimum Deployments** to **15.0**
4. In **Signing & Capabilities** tab → Click **+ Capability** → Add **HealthKit**

##### Step 2: Update Info.plist

Add the keys for your app's read and write operations to `ios/Runner/Info.plist`.
Read-only apps can omit `NSHealthUpdateUsageDescription`. Starting with 3.16.0,
the SDK checks the required descriptions during permission requests and
operations, throwing `ConfigurationException` with `permissionNotDeclared` for
missing or blank keys.

```xml

<dict>
    <!-- Existing keys -->

    <!-- Required: Describe why your app reads health data -->
    <key>NSHealthShareUsageDescription</key>
    <string>This app needs to read your health data to provide personalized insights.</string>

    <!-- Required: Describe why your app writes health data -->
    <key>NSHealthUpdateUsageDescription</key>
    <string>This app needs to save health data to track your progress.</string>
</dict>
```

> **Warning**: Vague or generic usage descriptions may result in App Store rejection.
> Be specific about *what* data you access and *why*.

### Quick Demo

```dart
import 'package:health_connector/health_connector.dart';

Future<void> quickStart() async {
  // 1. Check platform availability
  final status = await HealthConnector.getHealthPlatformStatus();
  if (status != HealthPlatformStatus.available) {
    print('Health platform not available: $status');
    return;
  }

  // 2. Create connector instance
  final connector = await HealthConnector.create(
    const HealthConnectorConfig(
      loggerConfig: HealthConnectorLoggerConfig(
        logProcessors: [PrintLogProcessor()],
      ),
    ),
  );

  // 3. Request permissions
  final results = await connector.requestPermissions([
    HealthDataType.steps.readPermission,
    HealthDataType.steps.writePermission,
  ]);

  // 4. Verify permissions were granted
  final granted = results.every((r) => r.status != PermissionStatus.denied);
  if (!granted) {
    print('Permissions denied');
    return;
  }

  // 5. Write data
  final now = DateTime.now();
  final records = [
    StepsRecord(
      id: HealthRecordId.none,
      startTime: now.subtract(Duration(hours: 3)),
      endTime: now.subtract(Duration(hours: 2)),
      count: Number(1500),
      metadata: Metadata.automaticallyRecorded(
        device: Device.fromType(DeviceType.phone),
      ),
    ),
    StepsRecord(
      id: HealthRecordId.none,
      startTime: now.subtract(Duration(hours: 2)),
      endTime: now.subtract(Duration(hours: 1)),
      count: Number(2000),
      metadata: Metadata.automaticallyRecorded(
        device: Device.fromType(DeviceType.phone),
      ),
    ),
  ];

  final recordIds = await connector.writeRecords(records);
  print('Wrote ${recordIds.length} records');

  // 6. Read data
  final response = await connector.readRecords(
    HealthDataType.steps.readInTimeRange(
      startTime: now.subtract(Duration(days: 1)),
      endTime: now,
    ),
  );

  print('Found ${response.records.length} records:');
  for (final record in response.records) {
    print(
      '  → ${record.count.value} steps (${record.startTime}-${record.endTime})',
    );
  }

  // 7. Aggregate data
  final totalSteps = await connector.aggregate(
    HealthDataType.steps.aggregateSum(
      startTime: now.subtract(Duration(days: 1)),
      endTime: now,
    ),
  );
  print('Total steps: ${totalSteps.value}');

  // 8. Delete data
  await connector.deleteRecords(HealthDataType.steps.deleteByIds(recordIds));
  print('Deleted ${recordIds.length} records');
}
```

> **What's Next?**
>
> - [Usage](https://health-connector.phamtunglam.com/guide/) section for API documentation.
> - [Synchronize data](https://health-connector.phamtunglam.com/guide/tasks/synchronize) incrementally.
> - [Supported Health Data Types](https://health-connector.phamtunglam.com/reference/health-data-types).

<!-- #endregion webapp-getting-started -->

<!-- #region webapp-core-sdk -->

## Usage

### Manage Permissions

#### Check Permission Status

> **iOS Privacy:** HealthKit purposefully restricts access to read
> authorization status to protect user privacy. The SDK explicitly exposes
> this platform behavior by returning `unknown` for all iOS read
> permissions. This is a native privacy feature, not an SDK limitation.

```dart
final status = await connector.getPermissionStatus(
  HealthDataType.steps.readPermission,
);

switch (status) {
  case PermissionStatus.granted:
    print('Steps read permission granted');
  case PermissionStatus.denied:
    print('Steps read permission denied');
  case PermissionStatus.unknown:
    print('Steps read permission unknown (iOS read)');
}
```

#### Workaround: Detecting iOS Read Status

> **Disclaimer:** This workaround attempts to infer permission status, which
> bypasses HealthKit's intended privacy design. Use only if your app
> genuinely needs to determine read permission status.

Since iOS returns `unknown` for read permissions, you can infer the status
by attempting a minimal read operation. If the read fails with
`AuthorizationException`, permission is denied.

```dart
Future<bool> hasReadPermission(HealthDataType dataType) async {
  try {
    // Attempt to read a single record to check access
    await connector.readRecords(
      dataType.readInTimeRange(
        startTime: DateTime.now().subtract(Duration(days: 1)),
        endTime: DateTime.now(),
        pageSize: 1, // Minimize data transfer
      ),
    );
    return true; // Read succeeded (or returned empty) -> Permission granted
  } on AuthorizationException {
    return false; // -> Permission denied
  }
}
```

#### Request Permissions

```dart
// 1. Define permissions to request
final permissions = [
  HealthDataType.steps.readPermission,
  HealthDataType.steps.writePermission,
  HealthDataType.weight.readPermission,
  HealthPlatformFeature.readHealthDataInBackground.permission,
];

// 2. Request permissions
final results = await connector.requestPermissions(permissions);

// 3. Process results
for (final result in results) {
  switch (result.status) {
    case PermissionStatus.granted:
      print('Granted: ${result.permission}');
    case PermissionStatus.denied:
      print('Denied: ${result.permission}');
    case PermissionStatus.unknown:
      print('Unknown: ${result.permission} (iOS read permission)');
  }
}
```

#### Get All Granted Permissions (Android Health Connect only)

> **iOS Privacy:** HealthKit does not allow apps to enumerate granted
> permissions, preventing user fingerprinting. This API throws
> `UnsupportedOperationException` on iOS.

```dart
try {
  final grantedPermissions = await connector.getGrantedPermissions();
  for (final permission in grantedPermissions) {
    print(
      'Granted: ${permission.dataType} (${permission.accessType})',
    );
  }
} on UnsupportedOperationException {
  print('Listing granted permissions is not supported on iOS');
}
```

#### Revoke All Permissions (Android Health Connect only)

> **iOS Privacy:** HealthKit does not support programmatic permission revocation. Users must manage
> permissions in the iOS Settings app. This API throws `UnsupportedOperationException` on iOS.

```dart
try {
  await connector.revokeAllPermissions();
  print('Permissions revoked');
} on UnsupportedOperationException {
  print('Programmatic revocation is not supported on iOS');
}
```

### Manage Features

### Check Runtime Capability Support

Data types, exercise types, exercise events, and platform features expose
`healthPlatformRequirements`. Resolve them against the platform and immutable
health platform context captured when the connector was created:

```dart
final status = connector.getSupportStatusFor(
  HealthDataType.steps.healthPlatformRequirements,
);
if (!status.isSupported) return;

print(connector.healthPlatformContext);
```

For `HealthPlatformFeature`, also call `getFeatureStatus()` because native
feature availability can change independently of its platform requirement.

> **Platform Behavior:**
>
> - **iOS:** HealthKit is built into the OS. All features are always available
>   (`HealthPlatformFeatureStatus.available`) and permissions are always granted
>   (`HealthPermissionsRequestStatus.granted`).
>
> - **Android:** Feature availability and permissions depend on the Health Connect
>   app version and Android OS version. Always check before requesting permissions.

#### Check Feature Availability

```dart
// Verify if a platform feature is supported on the user's device.
final status = await connector.getFeatureStatus(
  HealthPlatformFeature.readHealthDataInBackground,
);

if (status == HealthPlatformFeatureStatus.available) {
  print('Feature is available on this device');
} else {
  print('Feature not available on this device');
}
```

#### Request Feature Permission

```dart
// Once you've confirmed a feature is available, request permission to use it.
final status = await connector.requestPermissions([
  HealthPlatformFeature.readHealthDataInBackground.permission,
]);

if (status == HealthPermissionsRequestStatus.granted) {
  print('Feature permission granted');
} else {
  print('Feature permission denied');
}
```

### Read Data

> **Historical Data Access:**
>
> - Android Health Connect defaults to 30 days—request `HealthPlatformFeature.readHealthDataHistory` permission
> for older data.
>
> - iOS HealthKit has no restrictions for historical data access.

#### Read by ID

```dart
// 1. Define read request
final readRequest = HealthDataType.steps.readById(
  HealthRecordId('record-id'),
);

// 2. Process read request
final record = await connector.readRecord(readRequest);

// 3. Process result
if (record != null) {
  print('Found: ${record.count.value} steps');
} else {
  print('No record found.');
}
```

#### Read by Time Range

```dart
// 1. Define read request
final readRequest = HealthDataType.steps.readInTimeRange(
  startTime: DateTime.now().subtract(Duration(days: 7)),
  endTime: DateTime.now(),
);

// 2. Process read request
final response = await connector.readRecords(readRequest);

// 3. Process result
print('Found ${response.records.length} records');
for (final record in response.records) {
  print('${record.count.value} steps on ${record.startTime}');
}
```

#### Sort Records by Time

```dart
// Sort oldest first (ascending)
final oldestFirst = await connector.readRecords(
  HealthDataType.steps.readInTimeRange(
    startTime: DateTime.now().subtract(Duration(days: 7)),
    endTime: DateTime.now(),
    sortDescriptor: SortDescriptor.timeAscending,
  ),
);

// Sort newest first (descending) - default behavior
final newestFirst = await connector.readRecords(
  HealthDataType.steps.readInTimeRange(
    startTime: DateTime.now().subtract(Duration(days: 7)),
    endTime: DateTime.now(),
    sortDescriptor: SortDescriptor.timeDescending, // Default
  ),
);
```

#### Paginate Through All Records

```dart
// 1. Create read request with configured page size
var request = HealthDataType.steps.readInTimeRange(
  startTime: DateTime.now().subtract(Duration(days: 30)),
  endTime: DateTime.now(),
  pageSize: 100,
);

// 2. Fetch all pages
final allRecords = <StepsRecord>[];
while (true) {
  final response = await connector.readRecords(request);
  allRecords.addAll(response.records.cast<StepsRecord>());

  // Check if there are more pages
  if (response.nextPageRequest == null) {
    print('No more pages');

    break;
  }

  print('Fetching next page...');
  request = response.nextPageRequest!;
}

// 3. Print total records
print('Total: ${allRecords.length} records');
```

### Write Data

#### Write Single Record

```dart
// 1. Create record
final record = StepsRecord(
  // `id` must be `HealthRecordId.none` for new records
  id: HealthRecordId.none,
  startTime: DateTime.now().subtract(Duration(hours: 1)),
  endTime: DateTime.now(),
  count: Number(5000),
  metadata: Metadata.automaticallyRecorded(
    device: Device.fromType(DeviceType.phone),
  ),
);

// 2. Write record
final recordId = await connector.writeRecord(record);
print('Saved: $recordId');
```

#### Batch Write Multiple Records

```dart
final now = DateTime.now();

// 1. Create records
final records = [
  StepsRecord(
    id: HealthRecordId.none,
    startTime: now.subtract(Duration(hours: 3)),
    endTime: now.subtract(Duration(hours: 2)),
    count: Number(1500),
    metadata: Metadata.automaticallyRecorded(
      device: Device.fromType(DeviceType.phone),
    ),
  ),
  WeightRecord(
    id: HealthRecordId.none,
    time: now.subtract(Duration(hours: 1)),
    weight: Mass.fromKilograms(70.5),
    metadata: Metadata.automaticallyRecorded(
      device: Device.fromType(DeviceType.phone),
    ),
  ),
  HeightRecord(
    id: HealthRecordId.none,
    time: now,
    height: Length.fromMeters(1.75),
    metadata: Metadata.automaticallyRecorded(
      device: Device.fromType(DeviceType.phone),
    ),
  ),
];

// 2. Write records (atomic operation—all succeed or all fail)
final ids = await connector.writeRecords(records);
print('Wrote ${ids.length} records');
```

### Delete Data

> **Note:** Apps can only delete records they created—this is a platform security restriction.
> Attempting to delete records created by other apps will throw an `AuthorizationException`.

#### Delete by IDs

```dart
// 1. Define delete request
final request = HealthDataType.steps.deleteByIds([
  HealthRecordId('id-1'),
  HealthRecordId('id-2'),
]);

// 2. Delete specific steps records by IDs (atomic operation—all succeed or all fail)
await connector.deleteRecords(request);
print('Deleted');
```

#### Delete by Time Range

```dart
// 1. Define delete request
final request = HealthDataType.steps.deleteInTimeRange(
  startTime: DateTime.now().subtract(Duration(days: 7)),
  endTime: DateTime.now(),
);

// 2. Delete all steps records created in the past week (atomic
// operation—all succeed or all fail)
await connector.deleteRecords(request);
```

### Update Data

> **iOS Limitation:** HealthKit uses an immutable data model—records cannot be updated, only deleted
> and recreated. This is a platform security restriction.

#### Update Single Record (Android Health Connect only)

```dart
// 1. Fetch record to update
final record = await connector.readRecord(
  HealthDataType.steps.readById(HealthRecordId('record-id')),
);

// 2. Update record value
await connector.updateRecord(
  record.copyWith(count: Number(record.count.value + 500)),
);
print('Record updated');
```

#### iOS Workaround: Delete + Recreate

```dart
// 1. Delete existing record
await connector.deleteRecords(
  HealthDataType.steps.deleteByIds([existingRecord.id]),
);

// 2. Change record value
final newRecord = existingRecord.copyWith(
  id: HealthRecordId.none,
  count: Number(newValue),
);

// 3. Write new record with updated value
final newId = await connector.writeRecord(
  newRecord,
); // Note: ID changes after recreation
```

#### Batch Update (Android Health Connect only)

```dart
// 1. Fetch records to update
final response = await connector.readRecords(
  HealthDataType.steps.readInTimeRange(
    startTime: DateTime.now().subtract(Duration(days: 7)),
    endTime: DateTime.now(),
  ),
);

// 2. Apply changes
final updated = response.records
    .map((r) => r.copyWith(count: Number(r.count.value + 100)))
    .toList();

// 3. Update records (atomic operation—all succeed or all fail)
await connector.updateRecords(updated);
print('Updated ${updated.length} records');
```

### Aggregate Data

```dart
final now = DateTime.now();
final thirtyDaysAgo = now.subtract(Duration(days: 30));

// Calculate total steps for the past 30 days
final sumResult = await connector.aggregate(
  HealthDataType.steps.aggregateSum(
    startTime: thirtyDaysAgo,
    endTime: now,
  ),
);
print('Total steps: ${sumResult.value}');

// Calculate average weight for the past 30 days
final avgResult = await connector.aggregate(
  HealthDataType.weight.aggregateAvg(
    startTime: thirtyDaysAgo,
    endTime: now,
  ),
);
print('Average weight: ${avgResult.inKilograms} kg');

// Calculate minimum weight for the past 30 days
final minResult = await connector.aggregate(
  HealthDataType.weight.aggregateMin(
    startTime: thirtyDaysAgo,
    endTime: now,
  ),
);
print('Minimum weight: ${minResult.inKilograms} kg');

// Calculate maximum weight for the past 30 days
final maxResult = await connector.aggregate(
  HealthDataType.weight.aggregateMax(
    startTime: thirtyDaysAgo,
    endTime: now,
  ),
);
print('Maximum weight: ${maxResult.inKilograms} kg');
```

#### Aggregate by calendar day

The experimental `aggregateByDay()` API supports native aggregation metrics on each
platform, including steps, hydration, active energy and weight statistics.
It performs one native grouped query and returns a chronological result for every
complete local calendar day, including days without readable data.

```dart
final days = await connector.aggregateByDay(
  HealthDataType.hydration.aggregateSum(
    startTime: DateTime(2026, 10, 1),
    endTime: DateTime(2026, 11, 1),
  ),
);
for (final day in days) {
  final liters = day.value?.inLiters;
  // null means no readable measurement; zero remains a measured zero.
}
```

Both boundaries must be local day starts; the end is exclusive. The device time
zone is captured when native execution begins. Days follow calendar boundaries,
including 23- and 25-hour daylight saving transitions. UTC timestamps are accepted
when they identify the same local day boundaries. Partial days are rejected.
On Android, Health Connect uses records' local times and recorded zone offsets.
Historical travel data is not reprojected into the current device time zone;
returned boundaries identify each calendar date in the device calendar.

Samples overlapping the outer boundaries participate in native daily statistics;
results can differ from repeated `aggregate()` calls with strict daily filters.
HealthKit does not reveal denied read access, so null cannot prove that no data
exists. Native query failures are propagated as connector exceptions.

Daily aggregation uses the metrics each platform supports for the data type.

| Measurement | Android Health Connect | iOS HealthKit |
|:------------|:-----------------------|:--------------|
| Steps, hydration, active energy over a time range | Daily sum | Daily sum |
| Blood glucose, oxygen saturation, respiratory rate, VO₂ max | Min, max and average via `aggregate()` only | Daily min, max and average |
| Exercise and mindfulness session duration | Daily sum | Sum via `aggregate()` only |
| Sleep duration | Daily sum for sleep sessions | Sleep stage duration via `aggregate()` only |
| Apple Stand Hours | Unavailable | Sum via `aggregate()` only |
| Active energy for one saved workout | Via `aggregate()` only | Via `aggregate()` only |

### Synchronize Data

Data synchronization is an **incremental sync API** that retrieves **only
health data that has changed since your last sync**, dramatically reducing
bandwidth usage and improving performance for apps that need to stay
up-to-date with health data.

#### When to Use Sync vs Regular Reads

| Use Case                                                        | Recommended Approach  |
|:----------------------------------------------------------------|:----------------------|
| **Periodic background sync** (e.g., daily health data updates)  | Use `synchronize()` |
| **Real-time monitoring** of ongoing activity                    | Use `synchronize()` |
| **One-time data fetch** for a specific time range               | Use `readRecords()`   |
| **User-requested historical data** (e.g., "show me last month") | Use `readRecords()`   |

#### How Synchronization Works

Synchronization follows a **two-phase flow**:

1. **Phase 1: Set Checkpoint** (one-time setup)
    - Call `synchronize()` with `syncToken: null`
    - This establishes a point-in-time marker
    - Save the returned `nextSyncToken` for later use

2. **Phase 2: Fetch Changes** (repeated syncs)
    - Call `synchronize()` with your saved `syncToken`
    - Receive only records that changed since that token was created
        - **Upserted records**: New or updated records since last sync
        - **Deleted record IDs**: Records that were deleted since last sync
    - Always save the new `nextSyncToken` to continue tracking changes

#### Example: Complete Sync Flow

```dart
import 'package:health_connector/health_connector.dart';

// Use SharedPreferences, secure storage, or your preferred persistence layer
final storage = LocalTokenStorage();

// Step 1: Set Initial Checkpoint
Future<void> setupSyncCheckpoint() async {
  final connector = await HealthConnector.create();

  // Pass null to establish "now" as the starting synchronization point
  final result = await connector.synchronize(
    dataTypes: [HealthDataType.steps, HealthDataType.heartRate],
    syncToken: null,
  );

  // Save token for future syncs
  await storage.saveToken(result.nextSyncToken.toJson());
  print('Sync checkpoint established');
}

// Step 2: Fetch Changes Since Last Sync
Future<void> syncHealthData() async {
  final connector = await HealthConnector.create();

  // 1. Load saved token
  final tokenJson = await storage.loadToken();
  if (tokenJson == null) {
    print('No checkpoint found. Run setupSyncCheckpoint() first.');
    return;
  }

  final token = HealthDataSyncToken.fromJson(tokenJson);

  // 2. Fetch changes since the token was created
  final result = await connector.synchronize(
    dataTypes: [HealthDataType.steps, HealthDataType.heartRate],
    syncToken: token, // Use saved token
  );

  print('Sync results:');
  print('  • New/updated records: ${result.upsertedRecords.length}');
  print('  • Deleted record IDs: ${result.deletedRecordIds.length}');

  // 3. Process upserted records (new or modified)
  for (final record in result.upsertedRecords) {
    print('Upserted record: $record');
  }

  // 4. Process deletions
  for (final id in result.deletedRecordIds) {
    print('Deleted record ID: $id');
  }

  // 5. Always save the new token for the next sync
  await storage.saveToken(result.nextSyncToken.toJson());
  print('Sync complete');
}
```

#### Handling Pagination

When there are many changes, results are **paginated automatically**. Use
`hasMore` to detect pagination and fetch all pages in a loop:

```dart
Future<void> syncAllPages() async {
  final connector = await HealthConnector.create();

  // 1. Load sync token from storage
  final tokenJson = await storage.loadToken();
  if (tokenJson == null) {
    print('No checkpoint found');
    return;
  }

  var token = HealthDataSyncToken.fromJson(tokenJson);
  final allUpsertedRecords = <HealthRecord>[];
  final allDeletedRecordIds = <HealthRecordId>[];

  // 2. Fetch all pages until hasMore is false
  do {
    final result = await connector.synchronize(
      dataTypes: [HealthDataType.steps],
      syncToken: token,
    );

    allUpsertedRecords.addAll(result.upsertedRecords);
    allDeletedRecordIds.addAll(result.deletedRecordIds);

    // Update token for next page
    token = result.nextSyncToken;

    print('Fetched page with:');
    print('  • New/updated records: ${result.upsertedRecords.length}');
    print('  • Deleted record IDs: ${result.deletedRecordIds.length}');
  } while (result.hasMore);

  // 3. Process all changes together
  print('Sync results:');
  print('  • New/updated records: ${allUpsertedRecords.length}');
  print('  • Deleted record IDs: ${allDeletedRecordIds.length}');

  // 5. Save the final token for the next synchronization
  await storage.saveToken(token.toJson());
}
```

### Exercise Session Routes

Exercise routes contain GPS location data recorded during workouts, enabling map
visualization and distance tracking.

#### Request Permissions

> **IMPORTANT:** Exercise route permissions alone are NOT sufficient.
> You must also have the corresponding exercise session permissions as a foundation.
> Without session permissions, route operations will fail *even if route permissions are granted*.

| Operation            | Required Permissions                                                                                     |
|:---------------------|:---------------------------------------------------------------------------------------------------------|
| **Write route data** | `HealthDataType.exerciseSession.writePermission` + `HealthDataType.exerciseSession.writeExerciseRoutePermission` |
| **Read route data**  | `HealthDataType.exerciseSession.readPermission` + `HealthDataType.exerciseSession.readExerciseRoutePermission`   |

```dart
// Request both session permissions and route permissions
final permissions = [
  // Base session permissions - required foundation
  HealthDataType.exerciseSession.readPermission,
  HealthDataType.exerciseSession.writePermission,

  // Route-specific permissions
  HealthDataType.exerciseSession.readExerciseRoutePermission,
  HealthDataType.exerciseSession.writeExerciseRoutePermission,
];

final results = await connector.requestPermissions(permissions);
```

#### Write Exercise Sessions with Routes

```dart
final start = DateTime.now();
final end = start.add(Duration(hours: 1));

// 1. Create a route with GPS locations
final route = ExerciseRoute([
  ExerciseRouteLocation(
    time: start,
    latitude: 37.7749,
    longitude: -122.4194,
    altitude: Length.meters(10),
  ),
  ExerciseRouteLocation(
    time: start.add(Duration(minutes: 15)),
    latitude: 37.7751,
    longitude: -122.4180,
    altitude: Length.meters(12),
  ),
  ExerciseRouteLocation(
    time: start.add(Duration(minutes: 30)),
    latitude: 37.7755,
    longitude: -122.4165,
    altitude: Length.meters(8),
  ),
]);

// 2. Create the exercise session record with route data
final session = ExerciseSessionRecord(
  id: HealthRecordId.none,
  startTime: start,
  endTime: end,
  exerciseType: ExerciseType.running,
  exerciseRoute: route, // Attach route to session
  metadata: Metadata.automaticallyRecorded(),
);

// 3. Write the record
await connector.writeRecord(session);
```

#### Read Exercise Route Data

Routes are read separately from exercise session records using the `HealthConnector.readExerciseRoute()` API.
This lazy-loading pattern improves performance when you don't need route data.

```dart
// 1. Read exercise sessions
final response = await connector.readRecords(
  HealthDataType.exerciseSession.readInTimeRange(
    startTime: DateTime.now().subtract(Duration(days: 7)),
    endTime: DateTime.now(),
  ),
);

// 2. Load route for each session that might have GPS data
for (final session in response.records) {
  final route = await connector.readExerciseRoute(session.id);

  if (route != null) {
    print('Route has ${route.length} GPS points');
    print('Duration: ${route.duration}');

    for (final location in route.locations) {
      print('  → ${location.latitude}, ${location.longitude}');
    }
  } else {
    print('No route data for this session');
  }
}
```

<!-- #endregion webapp-core-sdk -->

## Handle Error

Every `HealthConnectorException` thrown by the SDK includes a `HealthConnectorErrorCode` that provides specific
details about what went wrong. Use this code to handle errors programmatically.

| Error Code                                  | Exception Type                      | Platform | Description & Causes                                                                                                            | Recovery Strategy                                                             |
|:--------------------------------------------|:------------------------------------|:---------|:--------------------------------------------------------------------------------------------------------------------------------|:------------------------------------------------------------------------------|
| `permissionNotGranted`                      | `AuthorizationException`            | Both     | Permission denied, revoked, or not determined.                                                                                  | Request permissions or guide user to settings.                                |
| `permissionNotDeclared`                     | `ConfigurationException`            | All      | Missing required permission in `AndroidManifest.xml` or `Info.plist`.                                                           | **Developer Error:** Add missing permissions to your app configuration.       |
| `healthServiceUnavailable`                  | `HealthServiceUnavailableException` | All      | Device doesn't support Health Connect (Android) or HealthKit (iPad).                                                            | Check `getHealthPlatformStatus()`. Gracefully disable health features.        |
| `healthServiceRestricted`                   | `HealthServiceUnavailableException` | All      | Health data access restricted by system policy (e.g. parental controls).                                                        | Gracefully disable health features and inform the user.                       |
| `healthServiceNotInstalledOrUpdateRequired` | `HealthServiceUnavailableException` | Android  | Health Connect app is missing or needs an update.                                                                               | Prompt user to install/update via `launchHealthAppPageInAppStore()`.          |
| `healthServiceDatabaseInaccessible`         | `HealthServiceException`            | iOS      | Device is locked and health database is encrypted/inaccessible.                                                                 | Wait for device unlock or notify user to unlock their device.                 |
| `ioError`                                   | `HealthServiceException`            | Android  | Device storage I/O failed while reading/writing records.                                                                        | Retry operation with exponential backoff.                                     |
| `remoteError`                               | `HealthServiceException`            | Android  | IPC communication with the underlying health service failed.                                                                    | Retry operation; usually a temporary system glitch.                           |
| `rateLimitExceeded`                         | `HealthServiceException`            | Android  | API request quota exhausted.                                                                                                    | Wait and retry later. Implement exponential backoff.                          |
| `dataSyncInProgress`                        | `HealthServiceException`            | Android  | Health Connect is currently syncing data; operations locked.                                                                    | Retry after a short delay.                                                    |
| `invalidArgument`                           | `InvalidArgumentException`          | All      | Invalid parameter, malformed record, or expired usage of a token.                                                               | Validate input. For expired sync tokens, restart sync with `syncToken: null`. |
| `unsupportedOperation`                      | `UnsupportedOperationException`     | All      | The requested operation is not supported on the current platform or OS version (e.g. accessing Android-only data types on iOS). | Check `healthPlatformRequirements` with `getSupportStatusFor()` before using the API. |
| `noData`                                    | `NoDataException`                   | Both     | No data contributed to the requested aggregation.                                                                               | Display a missing value.                                                      |
| `unknownError`                              | `UnknownException`                  | All      | An unclassified internal system error occurred.                                                                                 | Log the error details for debugging.                                          |

### Error Handling Example

```dart
try {
  await connector.writeRecord(record);
} on AuthorizationException catch (e) {
  print('Authorization failed: ${e.message}');
} on HealthServiceUnavailableException catch (e) {
  print('Health service unavailable: ${e.code}');
} on HealthServiceException catch (e) {
  switch (e.code) {
    case HealthConnectorErrorCode.rateLimitExceeded:
      print('Rate limit exceeded. Retrying in 5s...');
      break;

    case HealthConnectorErrorCode.dataSyncInProgress:
      print('Health Connect is busy syncing... Retrying later...');
      break;

    case HealthConnectorErrorCode.remoteError:
    case HealthConnectorErrorCode.ioError:
      print('Temporary system glitches. Retrying later...');
      break;

    default:
      print('Health Service Warning: ${e.message}');
      break;
  }
} on InvalidArgumentException catch (e) {
  print('Invalid data or expired token: ${e.message}');
} catch (e, stack) {
  print('Unexpected system error: $e');
}
```

## Logging

The Health Connector SDK adopts a **strict zero-logging policy by default**:

- **No Internal Logging**: The SDK never writes to `print`, `stdout`, or platform logs on its own.
- **Full Control**: You decide exactly where logs go. **Even low-level logs from native Swift/Kotlin code are routed
  through to Dart**, giving you a single control plane for all SDK activity.
- **Compliance Ready**: This architecture ensures no sensitive data is accidentally logged, making it easier to comply
  with privacy regulations(GDPR, HIPAA) and pass security reviews.

The system is configured via `HealthConnectorLoggerConfig`, where you define a list of
`logProcessors`. Each processor handles logs independently and asynchronously.

### Setup with Built-in Processors

```dart
// Configure logging with built-in processors
final connector = await HealthConnector.create(
  const HealthConnectorConfig(
    loggerConfig: HealthConnectorLoggerConfig(
      enableNativeLogging: false, // Optional: forward native Kotlin/Swift logs
      logProcessors: [
        // Print warnings and errors to console
        PrintLogProcessor(
          levels: [
            HealthConnectorLogLevel.warning,
            HealthConnectorLogLevel.error,
          ],
        ),

        // Send all logs to Dart:developer (integrates with DevTools)
        DeveloperLogProcessor(
          levels: HealthConnectorLogLevel.values,
        ),
      ],
    ),
  ),
);
```

For advanced logging needs beyond the built-in processors, you can create custom
log processors by extending `HealthConnectorLogProcessor`. This allows integration
with crash reporting services, remote logging systems, or specialized file logging.

### Common Use Cases

| Use Case                | Implementation Approach                                    |
|:------------------------|:-----------------------------------------------------------|
| **Crash reporting**     | Send error logs to Crashlytics/Sentry in `process()`       |
| **Remote logging**      | POST logs to your backend API                              |
| **Structured logging**  | Format as JSON for log aggregation services                |
| **Conditional logging** | Override `shouldProcess()` for environment-based filtering |

### Creating a Custom Processor

A custom processor must implement two key methods:

- **`process(HealthConnectorLog log)`**: Handles the log entry
- **`shouldProcess(HealthConnectorLog log)`**: Filters which logs to process

```dart
import 'dart:io';
import 'package:health_connector/health_connector.dart';

/// Custom processor that writes logs to a file
class FileLogProcessor extends HealthConnectorLogProcessor {
  final File logFile;

  const FileLogProcessor({
    required this.logFile,
    super.levels = HealthConnectorLogLevel.values,
  });

  @override
  Future<void> process(HealthConnectorLog log) async {
    try {
      final formatted = '${log.dateTime} [${log.level.name.toUpperCase()}] '
          '${log.message}\n';
      await logFile.writeAsString(formatted, mode: FileMode.append);
    } catch (e) {
      // Handle errors gracefully - avoid throwing from processors
      debugPrint('Failed to write log: $e');
    }
  }

  @override
  bool shouldProcess(HealthConnectorLog log) {
    // Optional: add custom filtering logic
    // This example only processes error-level logs
    return super.shouldProcess(log) &&
        log.level == HealthConnectorLogLevel.error;
  }
}
```

### Using a Custom Processor

Register your custom processor in the `HealthConnectorLoggerConfig`:

```dart
final connector = await HealthConnector.create(
  HealthConnectorConfig(
    loggerConfig: HealthConnectorLoggerConfig(
      logProcessors: [
        // Combine built-in and custom processors
        PrintLogProcessor(levels: [HealthConnectorLogLevel.error]),
        FileLogProcessor(logFile: File('/path/to/app.log')),
      ],
    ),
  ),
);
```

## Annotations and runtime requirements

Annotations communicate API lifecycle and usage constraints. Platform and
OS-version support is represented by each API's `healthPlatformRequirements`.

| Annotation | Description | Usage |
|:-----------|:------------|:------|
| `@readOnly` | System-calculated data type that cannot be written, updated, or deleted. | Use only supported read or aggregate operations. |
| `@internalUse` | Internal SDK API outside the public surface. | Do not use it in application code. |
| `@experimentalApi` | API may change before stabilization. | Review release notes before upgrading. |
| `@sinceV…` | Release that introduced the API. | Use it to confirm the minimum SDK version. |

The internal `supportedOn…` annotation constants remain available as deprecated
compatibility aliases until 4.0.0. New code must use
`HealthConnectRequirement` or `AppleHealthRequirement` in
`healthPlatformRequirements`.

Check runtime platform and version requirements before using a conditional API:

```dart
final support = connector.getSupportStatusFor(
  HealthDataType.infrequentMenstrualCycleEvent.healthPlatformRequirements,
);
if (!support.isSupported) return;
```

### Exercise Segment Weight, Set Index, and RPE (SDK Extension 21)

`ExerciseSessionSegmentEvent.weight`, `.setIndex`, and
`.rateOfPerceivedExertion` map to
[`ExerciseSegment.weight`](https://developer.android.com/reference/kotlin/androidx/health/connect/client/records/ExerciseSegment#weight),
[`ExerciseSegment.setIndex`](https://developer.android.com/reference/kotlin/androidx/health/connect/client/records/ExerciseSegment#setIndex),
and
[`ExerciseSegment.rateOfPerceivedExertion`](https://developer.android.com/reference/kotlin/androidx/health/connect/client/records/ExerciseSegment#rateOfPerceivedExertion)
in the Health Connect SDK. All three require a device whose Health Connect
Mainline module is at **SDK Extension 21 or higher**.

**Platform behavior summary:**

| Scenario                                          | Write behavior                           | Read value |
|:--------------------------------------------------|:-----------------------------------------|:-----------|
| Android 14+ with Mainline Extension 21+           | Persisted normally                       | Non-null   |
| Android 14+ without Mainline Extension 21 update  | Throws `UnsupportedOperationException`   | `null`     |
| Android < 14                                      | Throws `UnsupportedOperationException`   | `null`     |
| iOS HealthKit                                     | Throws `UnsupportedOperationException`   | `null`     |

**Recommended pattern: check the runtime requirements first.**

```dart
final support = connector.getSupportStatusFor(
  ExerciseSessionSegmentEvent.extendedFieldsRequirements,
);
final supportsExtendedFields = support.isSupported;

final segment = ExerciseSessionSegmentEvent(
  startTime: startTime,
  endTime: endTime,
  segmentType: ExerciseSegmentType.benchPress,
  repetitions: 10,
  weight: supportsExtendedFields ? Mass.kilograms(80) : null,
  setIndex: supportsExtendedFields ? 0 : null,
  rateOfPerceivedExertion: supportsExtendedFields ? 7.5 : null,
);

try {
  await connector.writeRecord(exerciseSession);
} on UnsupportedOperationException catch (e) {
  // Device does not support these segment fields.
  // Either omit them or inform the user.
  print('Segment weight, set index, or RPE not supported on this device: $e');
}
```

> **Important**: `getSupportStatusFor()` and the write-time guard use runtime
> device capabilities, not compile-time checks. The same app binary may succeed
> on one Android 14 device and throw on another, depending on whether that device
> has received the relevant Mainline update.

## References

### SDK Website

- [Health Connector SDK website](https://health-connector.phamtunglam.com/)
- [Supported health data type catalog](https://health-connector.phamtunglam.com/reference/health-data-types)

### Contributing

Contributions are welcome! See our [GitHub Issues](https://github.com/fam-tung-lam/health_connector/issues) to report
bugs or request features.

### License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
