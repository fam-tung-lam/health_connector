## 3.15.0

> Note: This release has breaking changes.

- **BREAKING** **FIX**: Defer validation of `NSHealthShareUsageDescription` and
  `NSHealthUpdateUsageDescription` to operations and permission requests.
  Throw `ConfigurationException` with `permissionNotDeclared` for a missing
  or blank required description, allowing read-only apps to initialize without
  a write description.
  ([#269](https://github.com/fam-tung-lam/health_connector/issues/269),
  [#271](https://github.com/fam-tung-lam/health_connector/issues/271),
  [cd937eaa](https://github.com/fam-tung-lam/health_connector/commit/cd937eaa3412d53ba75dd65a2b2b4418113be712)).
- **FEAT**: Expose the iOS version and declared HealthKit usage descriptions
  through `IOSHealthPlatformContext` in the internal platform client.
  ([b2daa960](https://github.com/fam-tung-lam/health_connector/commit/b2daa960ff85bb7e1e031fc3a791e7bd66e6fea9)).
- **FIX**: Establish an initial synchronization checkpoint after existing
  HealthKit samples and deletions so subsequent syncs return new changes.
  ([#266](https://github.com/fam-tung-lam/health_connector/issues/266),
  [c0016729](https://github.com/fam-tung-lam/health_connector/commit/c0016729f4463ce96fb9c8d105b6f8348c12b503)).
- **FIX**: Use the native sample start date and requested sort direction to
  generate `readRecords()` page tokens. Fix pagination for interval records,
  descending queries, and full pages of walking asymmetry records.
  ([04d604a7](https://github.com/fam-tung-lam/health_connector/commit/04d604a727620029696d2c2c5791587d5862e1f6)).

## 3.14.0

> Note: This release has breaking changes.

- **BREAKING** **FIX**: Throw `NoDataException` when no HealthKit data contributes
  to `aggregate()`. Preserve measured zeros.
  ([c67ee697](https://github.com/fam-tung-lam/health_connector/commit/c67ee6977e2b45021b776392c2009cf59e658c3f)).
- **FEAT**: Add experimental `aggregateByDay()` using native HealthKit statistics
  collection queries. Include unreadable days with null measurements.
  ([e770dfac](https://github.com/fam-tung-lam/health_connector/commit/e770dfac225c11b3e1126e4885ca4adb2b5e296a)).
- **FIX**: Align daily aggregates with calendar boundaries when a time-zone
  transition skips midnight.
  ([60fee4df](https://github.com/fam-tung-lam/health_connector/commit/60fee4df97c67a22e47e090d63e6913fa32ac888)).
- **FIX**: Accept zero-duration saved workouts in the active energy request mapper.
  ([9b899a61](https://github.com/fam-tung-lam/health_connector/commit/9b899a61b7442b55bc0c2334e8cc9ea74faaeec1)).

## 3.13.0

- **FEAT**: Read birth dates and biological sex from HealthKit with typed
  user characteristics and read-only permissions.
  ([7afbca1a](https://github.com/fam-tung-lam/health_connector/commit/7afbca1a9346002704c1fcd1a70a82cb238257bc)).

## 3.12.0

- **FEAT**: Populate `DataOrigin.displayName` with the source name from
  iOS HealthKit. ([8ac36083](https://github.com/fam-tung-lam/health_connector/commit/8ac3608320e169a17122547d2df3c7419fe85f7d))

## 3.11.1

- **DEPS**: Update `health_connector_core` to `3.11.1`.

## 3.11.0

- **FEAT**: Read active energy associated with a saved workout using HealthKit
  workout statistics on iOS 16 and later, with `totalEnergyBurned` as fallback.
  Use `totalEnergyBurned` on iOS 15. Return zero when energy is missing and an
  invalid-argument error when the workout does not exist
  ([#235](https://github.com/fam-tung-lam/health_connector/issues/235),
  [c5a50482](https://github.com/fam-tung-lam/health_connector/commit/c5a504821395646c70db5eb2a95f98159fab7587),
  [ee680bb4](https://github.com/fam-tung-lam/health_connector/commit/ee680bb4b7fe5fe12d61b2b78d1269388811fa89),
  [f7ff851a](https://github.com/fam-tung-lam/health_connector/commit/f7ff851aa8c51f986f77284151b627bbca7f7c5f),
  [121c347f](https://github.com/fam-tung-lam/health_connector/commit/121c347f70d26be9c6bf0c800917beddeff2807a)).
- **FIX**: Resolve HealthKit timezone metadata at each sample's start and end
  dates to preserve historical daylight saving time.
  ([56c3f313](https://github.com/fam-tung-lam/health_connector/commit/56c3f313f76d31bd95cee3f7ac53e12e9b2ee80c)).

## 3.10.1

- **BUILD**: Bump the minimum Flutter version from 3.3.0 to 3.38.0 and the
  Dart SDK constraint from `^3.9.2` to `^3.10.0`, which Flutter 3.38.0 ships
  ([#230](https://github.com/fam-tung-lam/health_connector/pull/230)).

## 3.10.0

- **FEAT**: Add read and sum-aggregation support for Apple Stand Hour records
  ([#217](https://github.com/fam-tung-lam/health_connector/issues/217)).
- **FEAT**: Return the current iOS version snapshot during connector
  initialization
  ([#223](https://github.com/fam-tung-lam/health_connector/pull/223)).
- **FIX**: Reject writes containing exercise-segment `setIndex` or
  `rateOfPerceivedExertion`, which HealthKit does not support
  ([#216](https://github.com/fam-tung-lam/health_connector/pull/216)).

## 3.9.5

- **FIX**: Distinguish indoor and outdoor cycling workouts using
  `HKMetadataKeyIndoorWorkout`. Missing, invalid, or `false` metadata maps to
  `ExerciseType.cycling`; `true` maps to `ExerciseType.cyclingStationary`
  ([#218](https://github.com/fam-tung-lam/health_connector/issues/218),
  [e5e0796d](https://github.com/fam-tung-lam/health_connector/commit/e5e0796d4de3c4850785d7e7ec29d9748414fdd7)).

## 3.9.4

- **FIX**: Declare that the iOS plugin does not collect HealthKit data in its privacy manifest. ([b47453f1](https://github.com/fam-tung-lam/health_connector/commit/b47453f1f88577ef76b061156abcb14597a6f18a))

## 3.9.3

- **CHORE**: Migrate the package from the Apache 2.0 License to the MIT License.
- **DOCS**: Retire package-level dartdoc tooling and directives because Health Connector SDK documentation now lives
  in the webapp. ([d2ca7bd5](https://github.com/fam-tung-lam/health_connector/commit/d2ca7bd5d86d4aaefd731be13fb4be8ed790b251))

## 3.9.2

- Update a `health_connector_core` to the latest release.

## 3.9.1

- **FIX**: Remove invalid `NSPrivacyAccessedAPICategoryHealthKit` and fix Podspec `resource_bundles` path. ([f7b6680a](https://github.com/fam-tung-lam/health_connector/commit/f7b6680aa7dba43031f697213dc12c746036f488))
- **FIX**: Map `distanceWalkingRunning` to `walkingRunningDistance`. ([9d4047bf](https://github.com/fam-tung-lam/health_connector/commit/9d4047bf410d66b5dad86096834c80c4612b77e5))

## 3.9.0

- **FEAT**: Implement runtime validation for ExerciseSessionSegmentEvent.weight. ([5021c7b5](https://github.com/fam-tung-lam/health_connector/commit/5021c7b5838673ae5a9496dafa78377ea90f968b))

## 3.8.1

- **FIX**: Correct iOS 16+ sleep stage raw value mapping. ([cb0d70f3](https://github.com/fam-tung-lam/health_connector/commit/cb0d70f3a9afe2f172725b4a2fa399ef7a78d5f4))

## 3.8.0

- **FEAT**: Add support for exercise session route. ([ecbe4f0a](https://github.com/fam-tung-lam/health_connector/commit/ecbe4f0a75164d120acf644a07dc408f9cfd3d8c))

## 3.7.0

- **FEAT**: Add support for exercise session events. ([3feda513](https://github.com/fam-tung-lam/health_connector/commit/3feda5132980266c72fd3ba4a26b6330532bd8ff))

## 3.6.0

- **FEAT**: Add support for peak expiratory flow rate data type. ([4e6c7145](https://github.com/fam-tung-lam/health_connector/commit/4e6c7145962598a4e89fb704413dd52e3ea302ac))
- **FEAT**: Add support for headphone audio exposure event data type. ([9deb01f3](https://github.com/fam-tung-lam/health_connector/commit/9deb01f36f2ada8e23d79262326af85070869ba9))
- **FEAT**: Add support for headphone audio exposure data type. ([c670cb6f](https://github.com/fam-tung-lam/health_connector/commit/c670cb6f52ab7484cd1d8d50e123a0afd9e6b970))
- **FEAT**: Add support for environmental audio exposure data type. ([a337fb61](https://github.com/fam-tung-lam/health_connector/commit/a337fb61da83adb431cb253609754df6dcb9635e))
- **FEAT**: Add support for low environmental audio exposure event data type. ([a629a7c1](https://github.com/fam-tung-lam/health_connector/commit/a629a7c1420536724bda801f83c9044933968ae4))
- **FEAT**: Add support for low cardio fitness event data type. ([0ae65a47](https://github.com/fam-tung-lam/health_connector/commit/0ae65a47af55db58d9ed1aa8147adc07bb485538))

## 3.5.0

- **FEAT**: Add support for running stride length and ground contact data
  types.
  ([204aa90b](https://github.com/fam-tung-lam/health_connector/commit/204aa90b7c5abc48e722accd4b137e9cf605ef89))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**: Add support for heart rate recovery one minute data type. ([6659d324](https://github.com/fam-tung-lam/health_connector/commit/6659d324405690a73938a47c595f7ff85455ac0a))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**: Add support for inhaler usage data type. ([85b48b3e](https://github.com/fam-tung-lam/health_connector/commit/85b48b3e444dfc4c0609682fb7214d409b1ec35f))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**: Add support for electrodermal activity data type. ([01287c2e](https://github.com/fam-tung-lam/health_connector/commit/01287c2e2ffbb5beaa8a7df327389a7b84b96b20))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**: Add support for insulin delivery data type. ([18970e7b](https://github.com/fam-tung-lam/health_connector/commit/18970e7b82ca32a27e1bd5dd42820fb673bcd196))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))
- **FEAT**: Add support for number of times fallen data type. ([1dcfc1ca](https://github.com/fam-tung-lam/health_connector/commit/1dcfc1ca5db255c76b0835e876da526394f4032a))
  ([e1031455](https://github.com/fam-tung-lam/health_connector/commit/e1031455b997d79d6337e573f3ecb05cb818870d))

## 3.4.0

- **FEAT**: Add support for forced expiratory volume data type.
  ([4abcf879](https://github.com/fam-tung-lam/health_connector/commit/4abcf8791ff0dc6d32f07fab5db55c9550fbdd88))
- **FEAT**: Add support for walking heart rate average data type.
  ([bf3d2e26](https://github.com/fam-tung-lam/health_connector/commit/bf3d2e261bf72e4500d27775423bb429a879a41f))
- **FEAT**: Add support for atrial fibrillation burden data type.
  ([9c9048c8](https://github.com/fam-tung-lam/health_connector/commit/9c9048c883bdb1d3d72ca931256273ed21391b65))
- **FEAT**: Add support for prolonged menstrual period event data type.
  ([419d825c](https://github.com/fam-tung-lam/health_connector/commit/419d825c02e09880f2ba726c76ba33d4790dea49))
- **FEAT**: Add support for persistent intermenstrual bleeding event data
  type.
  ([125df1d2](https://github.com/fam-tung-lam/health_connector/commit/125df1d247ab22c6e447afb7c46cede4d227bd4b))
- **FEAT**: Add support for irregular menstrual cycle event data type.
  ([ff15998d](https://github.com/fam-tung-lam/health_connector/commit/ff15998d0c40b7b02fc65cc1cd3e6f7c3e1d6bda))
- **FEAT**: Add support for infrequent menstrual cycle event data type.
  ([e4f533fe](https://github.com/fam-tung-lam/health_connector/commit/e4f533fe1709730ad4402d79904cd9564e866380))
- **FEAT**: Add support for walking steadiness event data types.
  ([6e140efb](https://github.com/fam-tung-lam/health_connector/commit/6e140efb85d128ce6c36e7054ffc1d592ef4aa02))

## 3.3.0

- **FEAT**: Add support for high heart event data type. ([8125ab49](https://github.com/fam-tung-lam/health_connector/commit/8125ab4987d062aa8eceebeb392999aa7e1542a2))
- **FEAT**: Add support for low heart event data type. ([8125ab49](https://github.com/fam-tung-lam/health_connector/commit/8125ab4987d062aa8eceebeb392999aa7e1542a2))
- **FEAT**: Add support for irregular heart rhythm event data type. ([8125ab49](https://github.com/fam-tung-lam/health_connector/commit/8125ab4987d062aa8eceebeb392999aa7e1542a2))

## 3.2.0

- **FEAT**: Add support for sleeping wrist temperature data type. ([db9b4993](https://github.com/fam-tung-lam/health_connector/commit/db9b4993dcfdc16e922e5e96a5628b9aaf1230e9))
- **FEAT**: Add support for walking step length data type. ([f3f9bfac](https://github.com/fam-tung-lam/health_connector/commit/f3f9bfacb2343c37fa727c577ffe246d8b498866))
- **FEAT**: Add support for Apple walking double support percentage data
  type.
  ([fafc83d0](https://github.com/fam-tung-lam/health_connector/commit/fafc83d0b395eb9f979dca28f19e42c16ec79715))
- **FEAT**: Add support for Apple walking asymmetry percentage data type.
  ([bd6592ea](https://github.com/fam-tung-lam/health_connector/commit/bd6592ea3d8312a1084ada140bbbe979cb8a91e0))
- **FEAT**: Add support for Apple walking steadiness data type. ([11147080](https://github.com/fam-tung-lam/health_connector/commit/11147080babf700748dc495c3929c074074859b9))
- **FEAT**: Add support for Apple stand time data type. ([bd654375](https://github.com/fam-tung-lam/health_connector/commit/bd6543759e179d43efae470e61b4c93576c15447))
- **FEAT**: Add support for Apple move time data type. ([72fa7772](https://github.com/fam-tung-lam/health_connector/commit/72fa7772bf559fe3caf0a75669702ab7be597885))
- **FEAT**: Add support for Apple exercise time data type. ([11bf1067](https://github.com/fam-tung-lam/health_connector/commit/11bf1067b0f2ecbd03a55fff1b41eaed45c82408))

## 3.1.0

- **FEAT**: Add support for forced vital capacity data type. ([fc61f630](https://github.com/fam-tung-lam/health_connector/commit/fc61f6304e77beaa4b3a2cc521042f71d05c2a1c))
- **FEAT**: Add support for peripheral perfusion index data type. ([d65e7a64](https://github.com/fam-tung-lam/health_connector/commit/d65e7a64801740e1e9ca590c8ec1d9d73aaf8d31))
- **FEAT**: Add support for blood alcohol content data type. ([b51edfa3](https://github.com/fam-tung-lam/health_connector/commit/b51edfa30fc65584a30360773fd12658480c0c32))
- **FEAT**: Add support for swimming strokes data type. ([003e3962](https://github.com/fam-tung-lam/health_connector/commit/003e39628a51fd801b1cd6fabc66c5aaa873655a))
- **FEAT**: Add support for alcoholic beverages data type. ([f181f0c8](https://github.com/fam-tung-lam/health_connector/commit/f181f0c82037b6e3c4eaa21cbdf4217683694c82))
- **FEAT**: Add support for contraceptive data type. ([bb1c4a2b](https://github.com/fam-tung-lam/health_connector/commit/bb1c4a2be7ffa26e54970a5d75d074913e7a0a68))
- **FEAT**: Add support for pregnancy data type. ([cd76cadd](https://github.com/fam-tung-lam/health_connector/commit/cd76caddf578842920bbfa8a173d01a0e744569f))
- **FEAT**: Add support for lactation data type. ([7bc3e945](https://github.com/fam-tung-lam/health_connector/commit/7bc3e945bc0ca993d52927a848ebd360cfbd3dbf))
- **FEAT**: Add support for progesterone test data type. ([85da283d](https://github.com/fam-tung-lam/health_connector/commit/85da283db70785e35e02a7d3e59c952766de37c9))
- **FEAT**: Add support for pregnancy test data type. ([7cfc4ed2](https://github.com/fam-tung-lam/health_connector/commit/7cfc4ed2b2a1991fad67f1fb4d11efd319a5e462))
- **FEAT**: Add support for running power data type. ([2a27d5d7](https://github.com/fam-tung-lam/health_connector/commit/2a27d5d7b60a17fe274d84456274f41cecf259f9))

## 3.0.1

- **PERF**: Flatten Pigeon DTO to improve communication performance between
  Flutter and native layers.
  ([cca96c1d](https://github.com/fam-tung-lam/health_connector/commit/cca96c1da60ecf51f097941c25aeb1c7b00d94cb))

## 3.0.0

> Note: This release has breaking changes.

- **FIX**: Add missing nutrient and health record DTOs to mappers and
  extensions.
  ([c74fdfa5](https://github.com/fam-tung-lam/health_connector/commit/c74fdfa5652cff62c021f2e7b443de6ffd2615ab))
- **FEAT**: Add incremental sync API.
  ([b6c8e67b](https://github.com/fam-tung-lam/health_connector/commit/b6c8e67b4055a0168b35ad26a29c553732e24193))
  ([966312be](https://github.com/fam-tung-lam/health_connector/commit/966312be8ac848d56224dc85ad404e51e77d896e))
- **FEAT**: Introduce sorting capability for read-records API.
  ([c2d82fa1](https://github.com/fam-tung-lam/health_connector/commit/c2d82fa160c0ea4fd4b4d623fadbce1ea731b05f))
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
- **BREAKING** **FEAT**: Enhance exception hierarchy.
  ([ddb4b8ae](https://github.com/fam-tung-lam/health_connector/commit/ddb4b8ae96008fdb5900e106fcb48e1d758619fd))
- **BREAKING** **FEAT**: Introduce `Frequency` measurement unit for
  heart/respiratory rates.
  ([80092ba3](https://github.com/fam-tung-lam/health_connector/commit/80092ba370fd989d150f9e62cafd54d5338ac8d3))

## 2.2.3

- **REFACTOR**: Remove sensitive data from logs. ([bbde572c](https://github.com/fam-tung-lam/health_connector/commit/bbde572c3f1abcb42c43c98d675ad91029a797ee))
- **FIX**: Fix infinite mapping loop when convert measurement unit DTO to
  domain model.
  ([93cce205](https://github.com/fam-tung-lam/health_connector/commit/93cce2059b0cbdd94212772071a029c131343c79))

## 2.2.2

- **FIX**: Add missing time zone offset DTO fields and correct offset
  mapping logic.
  ([26b1253c](https://github.com/fam-tung-lam/health_connector/commit/26b1253c8f22f9286a6a9b8fff620dbafd086789))

## 2.2.1

- Update a dependency to the latest release.

## 2.2.0

- **FEAT**: Add support for menstrual flow data types. ([178f272f](https://github.com/fam-tung-lam/health_connector/commit/178f272fdcfd5a13abefd4c751d42f595ee57058))
- **FEAT**: Add support for body mass index, waist circumference, and
  heart rate variability SDNN data types.
  ([1d3244c5](https://github.com/fam-tung-lam/health_connector/commit/1d3244c5050f8a058d996dfdd9728ff85f602e87))
- **FEAT**: Add support for intermenstrual bleeding data type. ([d629f8d1](https://github.com/fam-tung-lam/health_connector/commit/d629f8d141617145d9baca1fa02afd61735ca3b3))
- **FEAT**: Add support for basal body temperature data type. ([4b0120c6](https://github.com/fam-tung-lam/health_connector/commit/4b0120c636af47a6ebd4f427fd9a23d669e2d4b9))
- **FEAT**: Add support for basal energy burned data types. ([e2ecc6b9](https://github.com/fam-tung-lam/health_connector/commit/e2ecc6b9d8b17c80639d4774643b0b2f98e47484))
- **FEAT**: Add support for ovulation test result data type. ([a8f3b69a](https://github.com/fam-tung-lam/health_connector/commit/a8f3b69a47130c44970f3598304de3532d95cf0c))
- **FEAT**: Add support for cycling pedaling cadence data types. ([8a7c1830](https://github.com/fam-tung-lam/health_connector/commit/8a7c1830778ef6819f3ec44fca7037c58f213cad))

## 2.1.0

- **FEAT**: Add support for sexual activity and cervical mucus data types. ([972ea406](https://github.com/fam-tung-lam/health_connector/commit/972ea406b57846f83013bb0758046524e37311e4))
- **FEAT**: Add support for mindfulness session type and record. ([d0490c9d](https://github.com/fam-tung-lam/health_connector/commit/d0490c9dba99ff77ef0b3b4f999810c9e1db0bbc))
- **FEAT**: Add support for power data types. ([af790b23](https://github.com/fam-tung-lam/health_connector/commit/af790b237e1e8a3771b579bf0fcb62698d8b69d1))
- **REFACTOR**: Centralize metadata mapping handling. ([1ce8daca](https://github.com/fam-tung-lam/health_connector/commit/1ce8dacabfb3b04cb34f632fe0b70e7aae39993e))
- **FIX**: Persist blood pressure body position and measurement location
  data in custom metadata keys.
  ([32ae4e7e](https://github.com/fam-tung-lam/health_connector/commit/32ae4e7ebe1a07b0bc99a88df62aa8418b0f94e0))
- **FIX**: Ensure health record timestamps are stored as UTC. ([7f981fc2](https://github.com/fam-tung-lam/health_connector/commit/7f981fc2868062fead0b5fa7a4ad512adf4c8f24))

## 2.0.0

> **Note**: This release has breaking changes.

- **BREAKING** **FEAT**: Introduce `TimeDuration` unit and replace `Number` with it for sleep data types. ([459798dd](https://github.com/fam-tung-lam/health_connector/commit/459798dd25d3ff014b824f4d9d7f79aa27ac0f53))
- **BREAKING** **FEAT**: Unify deletion API with polymorphic request pattern. ([f67cf5ae](https://github.com/fam-tung-lam/health_connector/commit/f67cf5ae0cda0a513c37b844aa44e8815fde0996))
- **BREAKING** **REFACTOR**: Remove support for "delete-then-create" logic for iOS HealthKit. ([e79b1772](https://github.com/fam-tung-lam/health_connector/commit/e79b177270ebe925b20b0309a5a31e9d44e648b5))
- **BREAKING** **REFACTOR**: Standardize and synchronize error codes across platforms. ([121df395](https://github.com/fam-tung-lam/health_connector/commit/121df395899bf3ba919a4d51a3c29527c01ace0d))
- **FEAT**: Implement atomic batch writes on iOS HealthKit. ([9dbbd181](https://github.com/fam-tung-lam/health_connector/commit/9dbbd181792039140a704ebe404a4d03d6191f95))
- **FEAT**: Add support for exercise session data type. ([d36b528c](https://github.com/fam-tung-lam/health_connector/commit/d36b528c7f6ec5b7ae3a33e0e8137c557c870e46))
- **FEAT**: Add `updateRecords` API for batch record updates. ([04e5463e](https://github.com/fam-tung-lam/health_connector/commit/04e5463e96552c04c331b8025d6e5d831e28953e))
- **FEAT**: Implement `HealthConnectorInfiPListService` for validating the
  application's Info.plist configuration.
  ([7846492f](https://github.com/fam-tung-lam/health_connector/commit/7846492fd7ad77c1da66ed3f9a08d1bf6361a59d))
- **FEAT**: Add full support for distance records and data types. ([84e27c08](https://github.com/fam-tung-lam/health_connector/commit/84e27c0821bad311aaf7bf6f1d2b577b50365700))
- **FEAT**: Add full support for speed records and data types. ([f07714db](https://github.com/fam-tung-lam/health_connector/commit/f07714db7b9302eea65e19aabab9e036bafbcab6))
- **PERF**: Use HealthKit batch delete API instead of for-loop deletion. ([b4159af1](https://github.com/fam-tung-lam/health_connector/commit/b4159af1ff015cf9890feab2418a22bc1e034b99))
- **FIX**: Implement missing health record objects deletion for correlation sample types. ([655d865e](https://github.com/fam-tung-lam/health_connector/commit/655d865e8dce71c69280fefce476335164b04b4f))

## 1.4.0

- **FEAT**: Add blood glucose data type. ([18803d0f](https://github.com/fam-tung-lam/health_connector/commit/18803d0f6b182595f1dc1d747cdb8760a7423f1f))

## 1.3.0

- **DEPS**: Update a dependency to the latest release.
- **FEAT**: Add VO2Max data type. ([2a61940f](https://github.com/fam-tung-lam/health_connector/commit/2a61940f010c7f8e7bfca438c5f969ed178193ad))
- **FEAT**: Add respiratory rate data type. ([b6081fa6](https://github.com/fam-tung-lam/health_connector/commit/b6081fa6f99772e0b64b7ca272acf822854cc766))
- **FEAT**: Add oxygen saturation data type. ([51022aa1](https://github.com/fam-tung-lam/health_connector/commit/51022aa15d7d2d1c91b3512517f1edbbb0af9473))
- **FEAT**: Add resting heart rate data type. ([17bbf3b1](https://github.com/fam-tung-lam/health_connector/commit/17bbf3b142a15b17bf4ffb5a51ada4ca5b3fef0f))

## 1.2.2

- **FIX**: Prevent infinite recursion in nutrient record mappers. ([4f09dd9c](https://github.com/fam-tung-lam/health_connector/commit/4f09dd9c80695ff0d092bccd614d6974f7295931))
- **FIX**: Request auth for correlation component types not correlation itself. ([668afefa](https://github.com/fam-tung-lam/health_connector/commit/668afefaf435c764e02151f685bc9a99b7709d57))

## 1.2.1

- **FIX**: Ensure Pigeon completion callbacks execute on main thread. ([bc8c1d98](https://github.com/fam-tung-lam/health_connector/commit/bc8c1d98e6520b3bb8d5f8cb1264eae49f21e64c))
- **FIX**: Map blood pressure types to corresponding HealthKit types. ([ff057529](https://github.com/fam-tung-lam/health_connector/commit/ff057529d7397b80196b6063036526842973ff8d))

## 1.2.0

- **FEAT**: Add support for blood pressure records and data types. ([7c3d9525](https://github.com/fam-tung-lam/health_connector/commit/7c3d9525f880e13e893b7831c35185997b1b46cf))

## 1.1.0

- **FEAT**: Add support for nutrient and nutrition health data types. ([2c4d049a](https://github.com/fam-tung-lam/health_connector/commit/2c4d049af240da1f3841b1fa83e8351e51ab1fe2))

## 1.0.0

- **FEAT**: Implement iOS HealthKit platform client.
- **FEAT**: Add support for common health data types
