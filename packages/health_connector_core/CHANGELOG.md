## 3.15.0

> Note: This release has breaking changes.

- **BREAKING** **FIX**(hk_ios): Support deferred HealthKit usage-description
  validation. iOS apps must handle `ConfigurationException` with
  `permissionNotDeclared` at the operation or permission request that needs a
  missing description.
  ([#271](https://github.com/fam-tung-lam/health_connector/issues/271),
  [cd937eaa](https://github.com/fam-tung-lam/health_connector/commit/cd937eaa3412d53ba75dd65a2b2b4418113be712)).
- **FEAT**: Rename `OperatingSystemInfo` to `HealthPlatformContext`, with
  `AndroidHealthPlatformContext` and `IOSHealthPlatformContext` variants.
  Deprecate the previous type names until their removal in 4.0.0.
  Rename the internal platform-client getter to `healthPlatformContext`.
  ([#270](https://github.com/fam-tung-lam/health_connector/issues/270),
  [b2daa960](https://github.com/fam-tung-lam/health_connector/commit/b2daa960ff85bb7e1e031fc3a791e7bd66e6fea9)).
- **FEAT**: Add `IOSHealthPlatformContext.healthKitUsageDescriptions`, a list
  of `HealthKitUsageDescription` values for the non-empty descriptions declared
  by the iOS app.
- **FIX**: Preserve platform-provided speed samples above the public
  constructor's limit while retaining validation for newly created samples.
  ([06449b48](https://github.com/fam-tung-lam/health_connector/commit/06449b48374f9d95ec1bda7271eee3e1d11dae46)).

## 3.14.0

> Note: This release has breaking changes.

- **BREAKING** **FIX**: Throw `NoDataException` when no data contributes to
  `aggregate()`. Handle the new subtype and `HealthConnectorErrorCode.noData`
  in exhaustive switches.
  ([c67ee697](https://github.com/fam-tung-lam/health_connector/commit/c67ee6977e2b45021b776392c2009cf59e658c3f)).
- **FEAT**: Define experimental `aggregateByDay()` on the platform client and
  add `DailyAggregateResult` for a complete local day with a nullable measurement.
  ([e770dfac](https://github.com/fam-tung-lam/health_connector/commit/e770dfac225c11b3e1126e4885ca4adb2b5e296a)).
- **FIX**: Accept saved workouts with zero duration in active energy aggregation
  requests.
  ([9b899a61](https://github.com/fam-tung-lam/health_connector/commit/9b899a61b7442b55bc0c2334e8cc9ea74faaeec1)).

## 3.13.0

- **FEAT**: Add typed user characteristic descriptors, read-only permissions,
  Gregorian date-only `BirtDate`, and `BiologicalSex`.
  ([7afbca1a](https://github.com/fam-tung-lam/health_connector/commit/7afbca1a9346002704c1fcd1a70a82cb238257bc)).

## 3.12.0

- **FEAT**: Add optional `DataOrigin.displayName` for descriptive source names. ([8ac36083](https://github.com/fam-tung-lam/health_connector/commit/8ac3608320e169a17122547d2df3c7419fe85f7d))

## 3.11.1

- **FIX**: Restore JSON deserialization of persisted cycling distance sync tokens. ([bc5da997](https://github.com/fam-tung-lam/health_connector/commit/bc5da99790eaccbaa8bc2a1d1ff622358d68fd50))

## 3.11.0

- **FEAT**: Add `ExerciseSessionDataType.aggregateActiveEnergyBurnedFor` and
  `ExerciseSessionActiveEnergyAggregateRequest` to aggregate active energy for
  saved exercise sessions. Reject sessions without a saved record ID
  ([#235](https://github.com/fam-tung-lam/health_connector/issues/235),
  [2ec0633c](https://github.com/fam-tung-lam/health_connector/commit/2ec0633c1c3b1bd03a6cab48a7ba30e5253e3625)).
- **FEAT**: Add the `sinceV3_12_0` annotation for APIs introduced in the
  `health_connector` 3.12.0 release
  ([bfbd33ad](https://github.com/fam-tung-lam/health_connector/commit/bfbd33ad6ef902804bef7bc0a28cddaee54157e8)).

## 3.10.1

- **BUILD**: Bump the Dart SDK constraint from `^3.9.2` to `^3.10.0`, matching
  the workspace move to Flutter 3.38.0 ([#230](https://github.com/fam-tung-lam/health_connector/pull/230)).

## 3.10.0

- **FEAT**: Add read and sum-aggregation support for Apple Stand Hour records
  on HealthKit ([#217](https://github.com/fam-tung-lam/health_connector/issues/217)).
- **FEAT**: Add `setIndex` and `rateOfPerceivedExertion` to
  `ExerciseSessionSegmentEvent`
  ([#216](https://github.com/fam-tung-lam/health_connector/pull/216)).
- **FEAT**: Add runtime platform requirement, support status, and immutable
  operating-system information models
  ([#223](https://github.com/fam-tung-lam/health_connector/pull/223)).
- **FEAT**: Expose `healthPlatformRequirements` on health data types, exercise
  types, exercise events, and platform features
  ([#223](https://github.com/fam-tung-lam/health_connector/pull/223)).
- **DEPRECATED**: Replace platform-only support projections and legacy
  `supportedOn…` annotations with runtime requirements. Deprecated APIs remain
  available until 4.0.0
  ([#223](https://github.com/fam-tung-lam/health_connector/pull/223)).

## 3.9.4

- **FIX**: Define `ExerciseType.cycling` as outdoor cycling and
  `ExerciseType.cyclingStationary` as indoor cycling, with both types supported
  on HealthKit and Health Connect
  ([#218](https://github.com/fam-tung-lam/health_connector/issues/218),
  [e5e0796d](https://github.com/fam-tung-lam/health_connector/commit/e5e0796d4de3c4850785d7e7ec29d9748414fdd7)).

## 3.9.3

- **CHORE**: Migrate the package from the Apache 2.0 License to the MIT License.
- **DOCS**: Retire package-level dartdoc tooling and directives because Health Connector SDK documentation now lives
  in the webapp. ([d2ca7bd5](https://github.com/fam-tung-lam/health_connector/commit/d2ca7bd5d86d4aaefd731be13fb4be8ed790b251))

## 3.9.2

- **FIX**: Expose `deleteByIds` and `deleteInTimeRange` APIs for `NutritionDataType`. ([54afe082](https://github.com/fam-tung-lam/health_connector/commit/54afe08239f6c100bc1c833a2e00cc8ee3d2e76a))

## 3.9.1

- **FIX**: Allow `DistanceActivityRecord` to have `startTime == endTime` when getting data from health platforms, accommodating instantaneous records from iOS HealthKit where a zero-duration interval is considered valid. ([250f30ec](https://github.com/fam-tung-lam/health_connector/commit/250f30ec1be148162b8fbc2a3a078ceaddfa5d88))

## 3.9.0

- **FEAT**: Add support for `ExerciseSessionSegmentEvent.weight`. ([b747baab](https://github.com/fam-tung-lam/health_connector/commit/b747baabc8bc7ea71d804933796549f2ae0d09f4))

## 3.8.0

- **FEAT**: Add support for exercise session route. ([ecbe4f0a](https://github.com/fam-tung-lam/health_connector/commit/ecbe4f0a75164d120acf644a07dc408f9cfd3d8c))

## 3.7.0

- **FEAT**: Add support for exercise session events. ([3feda513](https://github.com/fam-tung-lam/health_connector/commit/3feda5132980266c72fd3ba4a26b6330532bd8ff))

## 3.6.0

- **FEAT**(health_connector_hk_iOS): Add support for peak expiratory flow rate data type. ([4e6c7145](https://github.com/fam-tung-lam/health_connector/commit/4e6c7145962598a4e89fb704413dd52e3ea302ac))
- **FEAT**(health_connector_hk_iOS): Add support for headphone audio exposure event data type. ([9deb01f3](https://github.com/fam-tung-lam/health_connector/commit/9deb01f36f2ada8e23d79262326af85070869ba9))
- **FEAT**(health_connector_hk_iOS): Add support for headphone audio exposure data type. ([c670cb6f](https://github.com/fam-tung-lam/health_connector/commit/c670cb6f52ab7484cd1d8d50e123a0afd9e6b970))
- **FEAT**(health_connector_hk_iOS): Add support for environmental audio exposure data type. ([a337fb61](https://github.com/fam-tung-lam/health_connector/commit/a337fb61da83adb431cb253609754df6dcb9635e))
- **FEAT**(health_connector_hk_iOS): Add support for low environmental audio exposure event data type. ([a629a7c1](https://github.com/fam-tung-lam/health_connector/commit/a629a7c1420536724bda801f83c9044933968ae4))
- **FEAT**(health_connector_hk_iOS): Add support for low cardio fitness event data type. ([0ae65a47](https://github.com/fam-tung-lam/health_connector/commit/0ae65a47af55db58d9ed1aa8147adc07bb485538))
- **FEAT**(health_connector_hc_Android): Add support for menstruation period data type. ([d45c46b9](https://github.com/fam-tung-lam/health_connector/commit/d45c46b94a2ce306feb14571225de8a1489912f8))
- **FEAT**(health_connector_hc_Android): Add support for skin temperature data type.
  ([d757efdc](https://github.com/fam-tung-lam/health_connector/commit/d757efdcab03c783b7865b5d8f59c3c3579f0de8)) ([f3c49796](https://github.com/fam-tung-lam/health_connector/commit/f3c49796f6ee17703dac10bc0d1fb5d3404f3a52))
- **FEAT**(health_connector_hc_Android): Add support for basal metabolic rate data type. ([871e4cf7](https://github.com/fam-tung-lam/health_connector/commit/871e4cf766209cf23801a8acb32dd109291c1ffb))

## 3.5.0

> Note: This release has breaking changes.

- **FEAT**(health_connector_hk_iOS): Add support for running stride length
  and ground contact data types.
  ([204aa90b](https://github.com/fam-tung-lam/health_connector/commit/204aa90b7c5abc48e722accd4b137e9cf605ef89))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**(health_connector_hk_iOS): Add support for heart rate recovery one
  minute data type.
  ([6659d324](https://github.com/fam-tung-lam/health_connector/commit/6659d324405690a73938a47c595f7ff85455ac0a))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**(health_connector_hk_iOS): Add support for inhaler usage data type.
  ([85b48b3e](https://github.com/fam-tung-lam/health_connector/commit/85b48b3e444dfc4c0609682fb7214d409b1ec35f))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**(health_connector_hk_iOS): Add support for electrodermal activity
  data type.
  ([01287c2e](https://github.com/fam-tung-lam/health_connector/commit/01287c2e2ffbb5beaa8a7df327389a7b84b96b20))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**(health_connector_hk_iOS): Add support for insulin delivery data type.
  ([18970e7b](https://github.com/fam-tung-lam/health_connector/commit/18970e7b82ca32a27e1bd5dd42820fb673bcd196))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**(health_connector_hk_iOS): Add support for number of times fallen
  data type.
  ([1dcfc1ca](https://github.com/fam-tung-lam/health_connector/commit/1dcfc1ca5db255c76b0835e876da526394f4032a))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **BREAKING** **FIX**: Use correct measurement unit types for health record
  aggregation results.
  ([273025e3](https://github.com/fam-tung-lam/health_connector/commit/273025e340122744afc06455a89fd29582d39e47))

## 3.4.0

- **FEAT**(health_connector_hk_iOS): Add support for forced expiratory volume
  data type.
  ([4abcf879](https://github.com/fam-tung-lam/health_connector/commit/4abcf8791ff0dc6d32f07fab5db55c9550fbdd88))
- **FEAT**(health_connector_hk_iOS): Add support for walking heart rate
  average data type.
  ([bf3d2e26](https://github.com/fam-tung-lam/health_connector/commit/bf3d2e261bf72e4500d27775423bb429a879a41f))
- **FEAT**(health_connector_hk_iOS): Add support for atrial fibrillation
  burden data type.
  ([9c9048c8](https://github.com/fam-tung-lam/health_connector/commit/9c9048c883bdb1d3d72ca931256273ed21391b65))
- **FEAT**(health_connector_hk_iOS): Add support for prolonged menstrual
  period event data type.
  ([419d825c](https://github.com/fam-tung-lam/health_connector/commit/419d825c02e09880f2ba726c76ba33d4790dea49))
- **FEAT**(health_connector_hk_iOS): Add support for persistent
  intermenstrual bleeding event data type.
  ([125df1d2](https://github.com/fam-tung-lam/health_connector/commit/125df1d247ab22c6e447afb7c46cede4d227bd4b))
- **FEAT**(health_connector_hk_iOS): Add support for irregular menstrual
  cycle event data type.
  ([ff15998d](https://github.com/fam-tung-lam/health_connector/commit/ff15998d0c40b7b02fc65cc1cd3e6f7c3e1d6bda))
- **FEAT**(health_connector_hk_iOS): Add support for infrequent menstrual
  cycle event data type.
  ([e4f533fe](https://github.com/fam-tung-lam/health_connector/commit/e4f533fe1709730ad4402d79904cd9564e866380))
- **FEAT**(health_connector_hk_iOS): Add support for walking steadiness
  event data types.
  ([6e140efb](https://github.com/fam-tung-lam/health_connector/commit/6e140efb85d128ce6c36e7054ffc1d592ef4aa02))

## 3.3.0

- **FEAT**(health_connector_hk_iOS): Add support for high heart event data
  type.
  ([8125ab49](https://github.com/fam-tung-lam/health_connector/commit/8125ab4987d062aa8eceebeb392999aa7e1542a2))
- **FEAT**(health_connector_hk_iOS): Add support for low heart event data
  type.
  ([8125ab49](https://github.com/fam-tung-lam/health_connector/commit/8125ab4987d062aa8eceebeb392999aa7e1542a2))
- **FEAT**(health_connector_hk_iOS): Add support for irregular heart rhythm
  event data type.
  ([8125ab49](https://github.com/fam-tung-lam/health_connector/commit/8125ab4987d062aa8eceebeb392999aa7e1542a2))

## 3.2.0

- **FEAT(health_connector_hk_ios)**: Add support for sleeping wrist
  temperature data type.
  ([db9b4993](https://github.com/fam-tung-lam/health_connector/commit/db9b4993dcfdc16e922e5e96a5628b9aaf1230e9))
- **FEAT(health_connector_hk_ios)**: Add support for walking step length
  data type.
  ([f3f9bfac](https://github.com/fam-tung-lam/health_connector/commit/f3f9bfacb2343c37fa727c577ffe246d8b498866))
- **FEAT(health_connector_hk_ios)**: Add support for Apple walking double
  support percentage data type.
  ([fafc83d0](https://github.com/fam-tung-lam/health_connector/commit/fafc83d0b395eb9f979dca28f19e42c16ec79715))
- **FEAT(health_connector_hk_ios)**: Add support for Apple walking asymmetry
  percentage data type.
  ([bd6592ea](https://github.com/fam-tung-lam/health_connector/commit/bd6592ea3d8312a1084ada140bbbe979cb8a91e0))
- **FEAT(health_connector_hk_ios)**: Add support for Apple walking steadiness
  data type.
  ([11147080](https://github.com/fam-tung-lam/health_connector/commit/11147080babf700748dc495c3929c074074859b9))
- **FEAT(health_connector_hk_ios)**: Add support for Apple stand time data
  type.
  ([bd654375](https://github.com/fam-tung-lam/health_connector/commit/bd6543759e179d43efae470e61b4c93576c15447))
- **FEAT(health_connector_hk_ios)**: Add support for Apple move time data
  type.
  ([72fa7772](https://github.com/fam-tung-lam/health_connector/commit/72fa7772bf559fe3caf0a75669702ab7be597885))
- **FEAT(health_connector_hk_ios)**: Add support for Apple exercise time
  data type.
  ([11bf1067](https://github.com/fam-tung-lam/health_connector/commit/11bf1067b0f2ecbd03a55fff1b41eaed45c82408))
- **FEAT(health_connector_hc_android)**: Add support for activity intensity
  data type.
  ([153e6a7f](https://github.com/fam-tung-lam/health_connector/commit/153e6a7f6654e1ec747c53cd3d2f42758dbb0c37))

## 3.1.0

- **FEAT(health_connector_hk_ios)**: Add support for forced vital capacity
  data type.
  ([fc61f630](https://github.com/fam-tung-lam/health_connector/commit/fc61f6304e77beaa4b3a2cc521042f71d05c2a1c))
- **FEAT(health_connector_hk_ios)**: Add support for peripheral perfusion
  index data type.
  ([d65e7a64](https://github.com/fam-tung-lam/health_connector/commit/d65e7a64801740e1e9ca590c8ec1d9d73aaf8d31))
- **FEAT(health_connector_hk_ios)**: Add support for blood alcohol content
  data type.
  ([b51edfa3](https://github.com/fam-tung-lam/health_connector/commit/b51edfa30fc65584a30360773fd12658480c0c32))
- **FEAT(health_connector_hk_ios)**: Add support for swimming strokes data
  type.
  ([003e3962](https://github.com/fam-tung-lam/health_connector/commit/003e39628a51fd801b1cd6fabc66c5aaa873655a))
- **FEAT(health_connector_hk_ios)**: Add support for alcoholic beverages
  data type.
  ([f181f0c8](https://github.com/fam-tung-lam/health_connector/commit/f181f0c82037b6e3c4eaa21cbdf4217683694c82))
- **FEAT(health_connector_hk_ios)**: Add support for contraceptive data
  type.
  ([bb1c4a2b](https://github.com/fam-tung-lam/health_connector/commit/bb1c4a2be7ffa26e54970a5d75d074913e7a0a68))
- **FEAT(health_connector_hk_ios)**: Add support for pregnancy data type.
  ([cd76cadd](https://github.com/fam-tung-lam/health_connector/commit/cd76caddf578842920bbfa8a173d01a0e744569f))
- **FEAT(health_connector_hk_ios)**: Add support for lactation data type.
  ([7bc3e945](https://github.com/fam-tung-lam/health_connector/commit/7bc3e945bc0ca993d52927a848ebd360cfbd3dbf))
- **FEAT(health_connector_hk_ios)**: Add support for progesterone test
  data type.
  ([85da283d](https://github.com/fam-tung-lam/health_connector/commit/85da283db70785e35e02a7d3e59c952766de37c9))
- **FEAT(health_connector_hk_ios)**: Add support for pregnancy test data
  type.
  ([7cfc4ed2](https://github.com/fam-tung-lam/health_connector/commit/7cfc4ed2b2a1991fad67f1fb4d11efd319a5e462))
- **FEAT(health_connector_hk_ios)**: Add support for running power data
  type.
  ([2a27d5d7](https://github.com/fam-tung-lam/health_connector/commit/2a27d5d7b60a17fe274d84456274f41cecf259f9))
- **FEAT(health_connector_hc_android)**: Add support for elevation gained
  data type.
  ([9e6b1ddf](https://github.com/fam-tung-lam/health_connector/commit/9e6b1ddf309da961e403720a1305f532d3d94479))
- **FEAT(health_connector_hc_android)**: Add support for steps cadence
  data type.
  ([7e82ea09](https://github.com/fam-tung-lam/health_connector/commit/7e82ea099d0cb992b03b5442baa68cd433d16b84))

## 3.0.1

- **FIX**: Add missing device parameter to `manualEntry` factory.
  ([81ada9ed](https://github.com/fam-tung-lam/health_connector/commit/81ada9edb01d3fb0f623e054dae8098d27810936))

## 3.0.0

> Note: This release has breaking changes.

- **FEAT**: Add new `ExperimentalApi` annotation. ([b22c4236](https://github.com/fam-tung-lam/health_connector/commit/b22c42366f8686ed6388a398f188cb33ec2d331f))
- **FEAT**: Add incremental sync API. ([b6c8e67b](https://github.com/fam-tung-lam/health_connector/commit/b6c8e67b4055a0168b35ad26a29c553732e24193))
  ([966312be](https://github.com/fam-tung-lam/health_connector/commit/966312be8ac848d56224dc85ad404e51e77d896e))
- **FEAT**: Introduce sorting capability for read-records API.
  ([c2d82fa1](https://github.com/fam-tung-lam/health_connector/commit/c2d82fa160c0ea4fd4b4d623fadbce1ea731b05f))
- **FEAT**: Introduce `HealthDataTypeCategory` enum to group health data
  types into meaningful categories.
  ([1d11eb43](https://github.com/fam-tung-lam/health_connector/commit/1d11eb4395e1115c3295ac253e8391cb4fb9d78c))
- **BREAKING** **REFACTOR**: Standardize naming conventions across health
  data models and APIs.
  ([aa824f72](https://github.com/fam-tung-lam/health_connector/commit/aa824f72c79fc6aac717c40c0dbbf784c2da9136),
  [ce45f8dc](https://github.com/fam-tung-lam/health_connector/commit/ce45f8dc884305bcddfa38ef1a5b785448fb0b6b),
  [1ba99856](https://github.com/fam-tung-lam/health_connector/commit/1ba99856a29f11f59fa04548da83d7fdd536ced1),
  [059c9ea0](https://github.com/fam-tung-lam/health_connector/commit/059c9ea071c9f122e8450f098703ea4b124288db),
  [399ebbe5](https://github.com/fam-tung-lam/health_connector/commit/399ebbe54f68fc27dd684ba1cf0df7002344a712),
  [6dd617fa](https://github.com/fam-tung-lam/health_connector/commit/6dd617fa02038900ab6bdcb42b2461b9d5b55c91),
  [50cbe79b](https://github.com/fam-tung-lam/health_connector/commit/50cbe79baf89d00edaa1de6d7368e0bee17e6818),
  [d83fc055](https://github.com/fam-tung-lam/health_connector/commit/d83fc055410d7780a33b4c5195a0bef223712062),
  [371d3679](https://github.com/fam-tung-lam/health_connector/commit/371d367926ffc5807e8aefe57df018ec7c29d63c),
  [29d9faac](https://github.com/fam-tung-lam/health_connector/commit/29d9faac930b1a4d52390551b45fb4e99f1274c1))
- **BREAKING** **REFACTOR**: Unify meal type enums across records. ([c70c336c](https://github.com/fam-tung-lam/health_connector/commit/c70c336c2021b9c19e26ac1e8902c28bfe70333c))
- **BREAKING** **REFACTOR**: Flatten `HeartRateMeasurementRecord` structure. ([4e0b5a7f](https://github.com/fam-tung-lam/health_connector/commit/4e0b5a7ffdfdd577234ba3750d9742ce76ffe9bc))
- **BREAKING** **FIX**: Remove non-functional `dataOrigin` parameters from
  `Metadata` constructors.
  ([1c90b4f5](https://github.com/fam-tung-lam/health_connector/commit/1c90b4f5caec9c6964ef3f856b17ec39de9b6fad))
- **BREAKING** **FEAT**: Enhance exception hierarchy. ([ddb4b8ae](https://github.com/fam-tung-lam/health_connector/commit/ddb4b8ae96008fdb5900e106fcb48e1d758619fd))
- **BREAKING** **FEAT**: Introduce `Frequency` measurement unit for
  heart/respiratory rates.
  ([80092ba3](https://github.com/fam-tung-lam/health_connector/commit/80092ba370fd989d150f9e62cafd54d5338ac8d3))
- **BREAKING** **FEAT**: Add validation range enforcement at instance
  creation.
  ([76cf37b6](https://github.com/fam-tung-lam/health_connector/commit/76cf37b6a2ab9a96fa80cf75a99254233ac47a09))

## 2.2.4

- **FIX**: Set supported on iOS Apple Health only for nutrient data types.
  ([e8796482](https://github.com/fam-tung-lam/health_connector/commit/e8796482b8b296e495d8cb96091c486e7176f651))

## 2.2.3

- **FIX**: Set `BasalEnergyBurnedHealthDataType` as supported on Apple Health
  only.
  ([550cdb56](https://github.com/fam-tung-lam/health_connector/commit/550cdb565d0a3a152319117f8686fa010867a1f7))

## 2.2.2

- **REFACTOR**: Use `ListEquality` from collection` package instead of
  custom implementation.
  ([9e99bac0](https://github.com/fam-tung-lam/health_connector/commit/9e99bac0bb75cb8a554517721c79a82a39e63322))

## 2.2.1

- **FEAT**: Add `@since2_3_0` annotation

## 2.2.0

- **FEAT**: Add support for menstrual flow data types. ([178f272f](https://github.com/fam-tung-lam/health_connector/commit/178f272fdcfd5a13abefd4c751d42f595ee57058))
- **FEAT(health_connector_hc_android)**: Add support for body water mass,
  bone mass, and heart rate variability RMSSD data types.
  ([321d4811](https://github.com/fam-tung-lam/health_connector/commit/321d48111704d149e659c96d89773b07f025a73d))
- **FEAT(health_connector_hk_ios)**: Add support for body mass index, waist
  circumference, and heart rate variability SDNN data types.
  ([1d3244c5](https://github.com/fam-tung-lam/health_connector/commit/1d3244c5050f8a058d996dfdd9728ff85f602e87))
- **FEAT**: Add support for intermenstrual bleeding data type. ([d629f8d1](https://github.com/fam-tung-lam/health_connector/commit/d629f8d141617145d9baca1fa02afd61735ca3b3))
- **FEAT**: Add support for basal body temperature data type. ([4b0120c6](https://github.com/fam-tung-lam/health_connector/commit/4b0120c636af47a6ebd4f427fd9a23d669e2d4b9))
- **FEAT**: Add support for basal energy burned (iOS) and total energy
  burned (Android) data types.
  ([e2ecc6b9](https://github.com/fam-tung-lam/health_connector/commit/e2ecc6b9d8b17c80639d4774643b0b2f98e47484))
- **FEAT**: Add support for ovulation test result data type. ([a8f3b69a](https://github.com/fam-tung-lam/health_connector/commit/a8f3b69a47130c44970f3598304de3532d95cf0c))
- **FEAT**: Add support for cycling pedaling cadence data types. ([8a7c1830](https://github.com/fam-tung-lam/health_connector/commit/8a7c1830778ef6819f3ec44fca7037c58f213cad))
- **REFACTOR**: Sort `HealthDataType.values` and `HealthDataType.nutrientValues` lists. ([f45550d7](https://github.com/fam-tung-lam/health_connector/commit/f45550d7e09371099a9593384860d5a25d58045f))

## 2.1.0

- **FIX**: Ensure health record timestamps are stored as UTC. ([7f981fc2](https://github.com/fam-tung-lam/health_connector/commit/7f981fc2868062fead0b5fa7a4ad512adf4c8f24))
- **FEAT**: Add support for sexual activity and cervical mucus data types. ([972ea406](https://github.com/fam-tung-lam/health_connector/commit/972ea406b57846f83013bb0758046524e37311e4))
- **FEAT**: Add support for mindfulness session type and record. ([d0490c9d](https://github.com/fam-tung-lam/health_connector/commit/d0490c9dba99ff77ef0b3b4f999810c9e1db0bbc))
- **FEAT**: Add support for power data types. ([af790b23](https://github.com/fam-tung-lam/health_connector/commit/af790b237e1e8a3771b579bf0fcb62698d8b69d1))

## 2.0.0

> **Note**: This release has breaking changes.

- **BREAKING** **FEAT**: Introduce `TimeDuration` unit and replace `Number`
  with it for sleep data types.
  ([459798dd](https://github.com/fam-tung-lam/health_connector/commit/459798dd25d3ff014b824f4d9d7f79aa27ac0f53))
- **BREAKING** **FEAT**: Unify deletion API with polymorphic request
  pattern.
  ([f67cf5ae](https://github.com/fam-tung-lam/health_connector/commit/f67cf5ae0cda0a513c37b844aa44e8815fde0996))
- **BREAKING** **REFACTOR**: Simplify `aggregate` and `readRecord` APIs by
  removing request/response wrappers.
  ([31673d12](https://github.com/fam-tung-lam/health_connector/commit/31673d12b945e017a9a2b34bfef539cdec4fea23))
- **BREAKING** **REFACTOR**: Remove support for individual nutrient data
  types on Android Health Connect.
  ([a9f7c9e4](https://github.com/fam-tung-lam/health_connector/commit/a9f7c9e47f9c0390ba4dc4eb3d6d7ed01e5772f1))
- **BREAKING** **REFACTOR**: Standardize and synchronize error codes across
  platforms.
  ([121df395](https://github.com/fam-tung-lam/health_connector/commit/121df395899bf3ba919a4d51a3c29527c01ace0d))
- **BREAKING** **REFACTOR**: Remove support for "delete-then-create" logic
  for iOS HealthKit.
  ([e79b1772](https://github.com/fam-tung-lam/health_connector/commit/e79b177270ebe925b20b0309a5a31e9d44e648b5))
- **FEAT**: Add support for exercise session data type. ([d36b528c](https://github.com/fam-tung-lam/health_connector/commit/d36b528c7f6ec5b7ae3a33e0e8137c557c870e46))
- **FEAT**: Add `updateRecords` API for batch record updates. ([04e5463e](https://github.com/fam-tung-lam/health_connector/commit/04e5463e96552c04c331b8025d6e5d831e28953e))
- **FEAT**: Add full support for distance records and data types. ([84e27c08](https://github.com/fam-tung-lam/health_connector/commit/84e27c0821bad311aaf7bf6f1d2b577b50365700))
- **FEAT**: Add full support for speed records and data types. ([f07714db](https://github.com/fam-tung-lam/health_connector/commit/f07714db7b9302eea65e19aabab9e036bafbcab6))
- **FIX**: Fix IDs validation in `DeleteRecordsByIdsRequest` factory constructor. ([d37817e5](https://github.com/fam-tung-lam/health_connector/commit/d37817e584163d7c140fef4868f54edda9c1528e))

## 1.4.0

- **FEAT**: Add blood glucose data type. ([eed289b4](https://github.com/fam-tung-lam/health_connector/commit/eed289b40c6d079b0997f16ad7f75881f84ec196))

## 1.3.0

- **FEAT**: Add VO2Max data type. ([1f885539](https://github.com/fam-tung-lam/health_connector/commit/1f8855396649275b9bc16e62dbbd2b66ef6745e0))
- **FEAT**: Add respiratory rate data type. ([75ba9138](https://github.com/fam-tung-lam/health_connector/commit/75ba913811f39879cb81c6eb121e1cf789ef5311))
- **FEAT**: Add oxygen saturation data type. ([8c0876b0](https://github.com/fam-tung-lam/health_connector/commit/8c0876b04480b311a3b8d516a2977a11feaff6b8))
- **FEAT**: Add resting heart rate data type. ([7bb5bbea](https://github.com/fam-tung-lam/health_connector/commit/7bb5bbea8b385d0915ec34257964e53f1d3fc4b5))

## 1.2.1

- **DEPS**: Update `health_connector_lint` to the latest version.

## 1.2.0

- **FEAT**: Add blood pressure records and data types. ([750251a9](https://github.com/fam-tung-lam/health_connector/commit/750251a9149b4d12f11e196261552db8689c0473))

## 1.1.0

- **FEAT**: Add support for nutrient and nutrition health data types.
  ([be34f9ed](https://github.com/fam-tung-lam/health_connector/commit/be34f9eda6adb25341b1f4c4b6f0513fad97d237))
  ([77e3a8d0](https://github.com/fam-tung-lam/health_connector/commit/77e3a8d00e6afaf43f56a24eb7c55621d82f63ad))

## 1.0.0

- **FEAT**: Add core foundation and health platform client.
