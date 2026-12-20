/// Core abstractions and models for cross-platform health data integration.
///
/// This library provides platform-agnostic interfaces and data types for
/// interacting with native health APIs across iOS and Android
/// health platforms.
library;

export 'src/config/health_connector_config.dart' show HealthConnectorConfig;
export 'src/models/exceptions/health_connector_error_code.dart'
    show HealthConnectorErrorCode;
export 'src/models/exceptions/health_connector_exception.dart'
    show
        HealthConnectorException,
        AuthorizationException,
        ConfigurationException,
        InvalidArgumentException,
        HealthServiceUnavailableException,
        HealthServiceException,
        UnsupportedOperationException,
        UnknownException,
        NoDataException;
export 'src/models/health_data_sync/health_data_sync_result.dart'
    show HealthDataSyncResult;
export 'src/models/health_data_sync/health_data_sync_token.dart'
    show HealthDataSyncToken;
export 'src/models/health_data_types/health_data_type.dart'
    hide
        MineralNutrientDataType,
        NutrientDataType,
        DietaryVitaminDataType,
        MacronutrientDataType;
export 'src/models/health_platform.dart'
    show HealthPlatform, HealthPlatformStatus;
export 'src/models/health_platform_context/android_sdk_extension_version.dart'
    show AndroidSDKExtensionVersion;
export 'src/models/health_platform_context/health_kit_usage_description.dart'
    show HealthKitUsageDescription;
export 'src/models/health_platform_context/health_platform_context.dart'
    show
        HealthPlatformContext,
        AndroidHealthPlatformContext,
        IOSHealthPlatformContext,
        // ignore: deprecated_member_use_from_same_package
        OperatingSystemInfo,
        // ignore: deprecated_member_use_from_same_package
        AndroidOperatingSystemInfo,
        // ignore: deprecated_member_use_from_same_package
        IOSOperatingSystemInfo;
export 'src/models/health_platform_context/ios_version.dart' show IOSVersion;
export 'src/models/health_platform_features/health_platform_feature.dart'
    show HealthPlatformFeature, HealthPlatformFeatureStatus;
export 'src/models/health_platform_requirements/health_platform_requirement.dart'
    show
        HealthPlatformRequirement,
        HealthPlatformRequirementsExtension,
        HealthConnectRequirement,
        AppleHealthRequirement;
export 'src/models/health_platform_requirements/health_platform_support_status.dart'
    show
        HealthPlatformSupportStatus,
        HealthPlatformSupported,
        HealthPlatformNotSupported,
        HealthPlatformNotSupportedReason;
export 'src/models/health_records/health_record.dart'
    hide
        DietaryMacronutrientRecord,
        DietaryMineralRecord,
        DietaryVitaminRecord,
        SpeedActivityRecord,
        DistanceActivityRecord;
export 'src/models/measurement_units/measurement_unit.dart'
    show
        MeasurementUnit,
        BloodGlucose,
        Energy,
        Frequency,
        Length,
        Mass,
        Number,
        Percentage,
        Power,
        Pressure,
        Temperature,
        TimeDuration,
        Velocity,
        Volume;
export 'src/models/metadata/metadata.dart'
    show Metadata, Device, DeviceType, RecordingMethod, DataOrigin;
export 'src/models/permissions/permission.dart'
    show
        HealthPlatformFeaturePermission,
        HealthDataPermission,
        UserCharacteristicPermission,
        HealthDataPermissionAccessType,
        PermissionStatus;
export 'src/models/requests/aggregate_requests/aggregation_metric.dart'
    show AggregationMetric;
export 'src/models/requests/read_requests/sort_descriptor.dart'
    show SortDescriptor;
export 'src/models/responses/daily_aggregate_result.dart'
    show DailyAggregateResult;
export 'src/models/responses/permission_request_result.dart'
    show PermissionRequestResult;
export 'src/models/user_characteristics/biological_sex.dart' show BiologicalSex;
export 'src/models/user_characteristics/birt_date.dart' show BirtDate;
export 'src/models/user_characteristics/user_characteristic_type.dart'
    show UserCharacteristicType;
