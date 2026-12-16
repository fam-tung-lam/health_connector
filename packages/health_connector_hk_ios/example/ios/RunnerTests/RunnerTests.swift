import Foundation
@testable import health_connector_hk_ios
import HealthKit
import XCTest

final class RunnerTests: XCTestCase {
    func testReadOnlyConfigurationAllowsClientCreationAndReadPermissionStatus() async throws {
        // Given
        let bundle = try makeBundle(usageDescriptions: ["NSHealthShareUsageDescription": "Read steps"])
        let permission = HealthDataPermissionRequestDto(accessType: .read, healthDataType: .steps)

        // When
        let client = try HealthConnectorClient.getOrCreate(bundle: bundle)
        let status = try await client.getPermissionStatus(permission: permission)

        // Then
        XCTAssertEqual(status, .unknown)
    }

    func testMixedPermissionRequestReportsOnlyTheMissingWriteUsageDescription() async throws {
        // Given
        let bundle = try makeBundle(usageDescriptions: ["NSHealthShareUsageDescription": "Read steps"])
        let client = try HealthConnectorClient.getOrCreate(bundle: bundle)
        let permissions: [PermissionRequestDto] = [
            HealthDataPermissionRequestDto(accessType: .read, healthDataType: .steps),
            ExerciseRoutePermissionRequestDto(accessType: .write),
        ]

        // When
        do {
            _ = try await client.requestPermissions(permissions: permissions)
            XCTFail("Expected write usage description to be required")
        } catch let error as HealthConnectorError {
            // Then
            let dto = error.toErrorDto()
            XCTAssertEqual(dto.code, "PERMISSION_NOT_DECLARED")
            XCTAssertEqual(dto.message, "Missing Info.plist keys: NSHealthUpdateUsageDescription")
        }
    }

    func testReadOperationRejectsBlankUsageDescription() async throws {
        // Given
        let bundle = try makeBundle(usageDescriptions: ["NSHealthShareUsageDescription": " \n "])
        let client = try HealthConnectorClient.getOrCreate(bundle: bundle)

        // When
        do {
            _ = try await client.readBirthDate()
            XCTFail("Expected read usage description to be required")
        } catch let error as HealthConnectorError {
            // Then
            let dto = error.toErrorDto()
            XCTAssertEqual(dto.code, "PERMISSION_NOT_DECLARED")
            XCTAssertEqual(dto.message, "Missing Info.plist keys: NSHealthShareUsageDescription")
        }
    }

    func testDeleteOperationRequiresWriteUsageDescription() async throws {
        // Given
        let bundle = try makeBundle(usageDescriptions: [:])
        let client = try HealthConnectorClient.getOrCreate(bundle: bundle)
        let request = DeleteRecordsByIdsRequestDto(dataType: .steps, recordIds: [UUID().uuidString])

        // When
        do {
            try await client.deleteRecordsByIds(request: request)
            XCTFail("Expected write usage description to be required")
        } catch let error as HealthConnectorError {
            // Then
            let dto = error.toErrorDto()
            XCTAssertEqual(dto.code, "PERMISSION_NOT_DECLARED")
            XCTAssertEqual(dto.message, "Missing Info.plist keys: NSHealthUpdateUsageDescription")
        }
    }

    func testDailyAggregationAcrossSkippedMidnightInSantiago() async throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = try XCTUnwrap(TimeZone(identifier: "America/Santiago"))
        let formatter = ISO8601DateFormatter()
        // September 6 starts at 01:00 local time. The following day starts at 00:00 again.
        let boundaries = try [
            "2026-09-05T00:00:00-04:00", "2026-09-06T01:00:00-03:00",
            "2026-09-07T00:00:00-03:00", "2026-09-08T00:00:00-03:00",
        ].map { try XCTUnwrap(formatter.date(from: $0)) }
        let sample = try makeHydrationSample(
            start: "2026-09-07T00:30:00-03:00",
            end: "2026-09-07T00:30:00-03:00",
            metadata: nil
        )
        let handler = HydrationHandler(healthStore: HKHealthStore())
        let milliseconds = boundaries.map { Int64($0.timeIntervalSince1970 * 1000) }

        for startIndex in 0 ... 2 {
            let days = try await handler.dailyAggregates(
                metric: .sum, startTime: boundaries[startIndex], endTime: boundaries[3], calendar: calendar
            ) { query in
                XCTAssertEqual(query.intervalComponents.day, 1)
                XCTAssertEqual(query.intervalComponents.timeZone, calendar.timeZone)
                let clock = calendar.dateComponents([.hour, .minute, .second], from: query.anchorDate)
                XCTAssertEqual(clock, DateComponents(hour: 0, minute: 0, second: 0))
                // Only the query interval containing the 00:30 sample has a quantity.
                let lower = try XCTUnwrap(calendar.nextDate(
                    after: sample.startDate, matching: clock, matchingPolicy: .nextTime, direction: .backward
                ))
                let upper = try XCTUnwrap(calendar.nextDate(
                    after: sample.startDate, matching: clock, matchingPolicy: .nextTime
                ))
                return { day in
                    (lower ..< upper).contains(day) ? sample.quantity : nil
                }
            }

            XCTAssertEqual(days.map(\.startTime), Array(milliseconds[startIndex ..< 3]))
            XCTAssertEqual(days.map(\.endTime), Array(milliseconds[(startIndex + 1) ... 3]))
            XCTAssertEqual(days.map(\.value), Array(repeating: nil, count: 2 - startIndex) + [0.25])
        }
    }

    func testOperatingSystemInfoIncludesVersionAndUsageDescriptions() throws {
        // Given
        let version = OperatingSystemVersion(
            majorVersion: 17,
            minorVersion: 4,
            patchVersion: 1
        )
        let bundle = try makeBundle(usageDescriptions: [
            "NSHealthShareUsageDescription": "Read steps",
            "NSHealthUpdateUsageDescription": " ",
        ])
        let usageDescriptions = HealthKitUsageDescriptions(bundle: bundle)

        // When
        let dto = version.toOperatingSystemInfoDto(usageDescriptions: usageDescriptions)

        // Then
        XCTAssertEqual(dto.majorVersion, 17)
        XCTAssertEqual(dto.minorVersion, 4)
        XCTAssertEqual(dto.patchVersion, 1)
        XCTAssertTrue(dto.hasHealthShareUsageDescription)
        XCTAssertFalse(dto.hasHealthUpdateUsageDescription)
    }

    func testAppleStandHourStatusMapperMapsStoodStatus() throws {
        let status = try AppleStandHourStatusDto(
            standHourValue: HKCategoryValueAppleStandHour.stood.rawValue
        )

        XCTAssertEqual(status, .stood)
    }

    func testAppleStandHourStatusMapperMapsIdleStatus() throws {
        let status = try AppleStandHourStatusDto(
            standHourValue: HKCategoryValueAppleStandHour.idle.rawValue
        )

        XCTAssertEqual(status, .idle)
    }

    func testAppleStandHourStatusMapperRejectsUnknownStatusWithoutExposingValue() {
        XCTAssertThrowsError(try AppleStandHourStatusDto(standHourValue: Int.max)) { error in
            guard case let HealthConnectorError.invalidArgument(message, _, context) = error else {
                return XCTFail("Expected invalidArgument, got \(error)")
            }

            XCTAssertEqual(message, "Invalid Apple Stand Hour category value")
            XCTAssertEqual(context?["data_type"] as? String, "appleStandHour")
            XCTAssertNil(context?["value"])
        }
    }

    func testAppleStandHourMapperRejectsWrongCategoryWithoutExposingIdentifier() throws {
        let sleepType = try XCTUnwrap(HKObjectType.categoryType(forIdentifier: .sleepAnalysis))
        let sample = HKCategorySample(
            type: sleepType,
            value: HKCategoryValueSleepAnalysis.inBed.rawValue,
            start: Date(timeIntervalSince1970: 0),
            end: Date(timeIntervalSince1970: 3600)
        )

        XCTAssertThrowsError(try sample.toAppleStandHourRecordDto()) { error in
            guard case let HealthConnectorError.invalidArgument(message, _, context) = error else {
                return XCTFail("Expected invalidArgument, got \(error)")
            }

            XCTAssertEqual(message, "Expected Apple Stand Hour category type")
            XCTAssertEqual(context?["data_type"] as? String, "appleStandHour")
            XCTAssertNil(context?["actual"])
        }
    }

    func testAppleStandHourAggregationCountsOnlyStoodSamples() throws {
        let samples = try [
            makeAppleStandHourSample(value: HKCategoryValueAppleStandHour.stood.rawValue),
            makeAppleStandHourSample(value: HKCategoryValueAppleStandHour.idle.rawValue),
            makeAppleStandHourSample(value: HKCategoryValueAppleStandHour.stood.rawValue),
        ]

        XCTAssertEqual(try AppleStandHourHandler.countStoodHours(in: samples), 2.0)
    }

    func testStandHourAggregationDistinguishesMissingDataFromIdleHours() throws {
        let idle = try makeAppleStandHourSample(value: HKCategoryValueAppleStandHour.idle.rawValue)

        XCTAssertThrowsError(try AppleStandHourHandler.countStoodHours(in: [])) { error in
            XCTAssertEqual((error as? HealthConnectorError)?.toErrorDto().code, "NO_DATA")
        }
        XCTAssertEqual(try AppleStandHourHandler.countStoodHours(in: [idle]), 0.0)
    }

    func testHealthKitErrorMapperDistinguishesNoDataFromDatabaseAccessErrors() {
        let empty = HealthConnectorError.create(from: HKError(.errorNoData))
        let locked = HealthConnectorError.create(from: HKError(.errorDatabaseInaccessible))

        XCTAssertEqual(empty.toErrorDto().code, "NO_DATA")
        XCTAssertEqual(locked.toErrorDto().code, "HEALTH_SERVICE_DATABASE_INACCESSIBLE")
    }

    func testQuantityAggregationWithoutStatisticsThrowsNoData() {
        let handler = StepsHandler(healthStore: HKHealthStore())

        XCTAssertThrowsError(try handler.extractQuantity(from: nil, for: .sum)) { error in
            XCTAssertEqual((error as? HealthConnectorError)?.code, "NO_DATA")
        }
    }

    func testQuantityAggregationWithoutMetricValueThrowsNoData() {
        struct EmptyStatistics: AggregationStatistics {
            func quantity(for metric: AggregationMetricDto) -> HKQuantity? { nil }
        }

        let handler = StepsHandler(healthStore: HKHealthStore())
        XCTAssertThrowsError(try handler.extractQuantity(from: EmptyStatistics(), for: .sum)) { error in
            XCTAssertEqual((error as? HealthConnectorError)?.code, "NO_DATA")
        }
    }

    func testOffsetsUseHistoricalWinterAndSummerTime() throws {
        // Given
        let cases: [(dates: (start: String, end: String), offset: Int64)] = [
            (("2026-01-15T22:30:00Z", "2026-01-15T22:35:00Z"), 3600),
            (("2026-07-15T22:30:00Z", "2026-07-15T22:35:00Z"), 7200),
        ]

        for testCase in cases {
            let sample = try makeHydrationSample(
                start: testCase.dates.start,
                end: testCase.dates.end,
                metadata: [HKMetadataKeyTimeZone: "Europe/Berlin"]
            )

            // When
            let startOffset = StartTimeZoneOffsetKey.read(from: sample.metadata, at: sample.startDate)
            let endOffset = EndTimeZoneOffsetKey.read(from: sample.metadata, at: sample.endDate)

            // Then
            XCTAssertEqual(startOffset, testCase.offset)
            XCTAssertEqual(endOffset, testCase.offset)
        }
    }

    func testOffsetsFollowDaylightSavingTransitions() throws {
        // Given
        let cases: [(dates: (start: String, end: String), offsets: (start: Int64, end: Int64))] = [
            (("2026-03-29T00:30:00Z", "2026-03-29T01:30:00Z"), (3600, 7200)),
            (("2026-10-25T00:30:00Z", "2026-10-25T01:30:00Z"), (7200, 3600)),
        ]

        for testCase in cases {
            let sample = try makeHydrationSample(
                start: testCase.dates.start,
                end: testCase.dates.end,
                metadata: [HKMetadataKeyTimeZone: "Europe/Berlin"]
            )

            // When
            let startOffset = StartTimeZoneOffsetKey.read(from: sample.metadata, at: sample.startDate)
            let endOffset = EndTimeZoneOffsetKey.read(from: sample.metadata, at: sample.endDate)

            // Then
            XCTAssertEqual(startOffset, testCase.offsets.start)
            XCTAssertEqual(endOffset, testCase.offsets.end)
        }
    }

    func testExplicitOffsetsOverrideTheNativeTimeZone() throws {
        // Given
        let sample = try makeHydrationSample(
            start: "2026-03-29T00:30:00Z",
            end: "2026-03-29T01:30:00Z",
            metadata: [
                HKMetadataKeyTimeZone: "Europe/Berlin",
                StartTimeZoneOffsetKey.fullKey: NSNumber(value: -18000),
                EndTimeZoneOffsetKey.fullKey: NSNumber(value: -14400),
            ]
        )

        // When
        let startOffset = StartTimeZoneOffsetKey.read(from: sample.metadata, at: sample.startDate)
        let endOffset = EndTimeZoneOffsetKey.read(from: sample.metadata, at: sample.endDate)

        // Then
        XCTAssertEqual(startOffset, -18000)
        XCTAssertEqual(endOffset, -14400)
    }

    func testUnavailableOffsetsRemainUnknown() throws {
        // Given
        let sample = try makeHydrationSample(
            start: "2026-01-15T22:30:00Z",
            end: "2026-01-15T22:35:00Z",
            metadata: nil
        )

        // When
        let startOffset = StartTimeZoneOffsetKey.read(from: sample.metadata, at: sample.startDate)
        let endOffset = EndTimeZoneOffsetKey.read(from: sample.metadata, at: sample.endDate)

        // Then
        XCTAssertNil(startOffset)
        XCTAssertNil(endOffset)
    }

    func testInvalidTimeZoneLeavesOffsetsUnknown() {
        // Given
        let metadata: [String: Any] = [HKMetadataKeyTimeZone: "Invalid/TimeZone"]

        // When
        let startOffset = StartTimeZoneOffsetKey.read(from: metadata, at: Date(timeIntervalSince1970: 0))
        let endOffset = EndTimeZoneOffsetKey.read(from: metadata, at: Date(timeIntervalSince1970: 0))

        // Then
        XCTAssertNil(startOffset)
        XCTAssertNil(endOffset)
    }

    private func makeBundle(usageDescriptions: [String: String]) throws -> Bundle {
        let fileManager = FileManager.default
        let bundleURL = fileManager.temporaryDirectory.appendingPathComponent("\(UUID().uuidString).bundle")
        try fileManager.createDirectory(at: bundleURL, withIntermediateDirectories: false)
        addTeardownBlock { try fileManager.removeItem(at: bundleURL) }

        let plist = try PropertyListSerialization.data(fromPropertyList: usageDescriptions, format: .xml, options: 0)
        try plist.write(to: bundleURL.appendingPathComponent("Info.plist"))

        return try XCTUnwrap(Bundle(url: bundleURL))
    }

    private func makeHydrationSample(
        start: String,
        end: String,
        metadata: [String: Any]?
    ) throws -> HKQuantitySample {
        let type = try XCTUnwrap(HKObjectType.quantityType(forIdentifier: .dietaryWater))
        let formatter = ISO8601DateFormatter()

        return try HKQuantitySample(
            type: type,
            quantity: HKQuantity(unit: .liter(), doubleValue: 0.25),
            start: XCTUnwrap(formatter.date(from: start)),
            end: XCTUnwrap(formatter.date(from: end)),
            metadata: metadata
        )
    }

    private func makeAppleStandHourSample(value: Int) throws -> HKCategorySample {
        let type = try XCTUnwrap(HKObjectType.categoryType(forIdentifier: .appleStandHour))

        return HKCategorySample(
            type: type,
            value: value,
            start: Date(timeIntervalSince1970: 0),
            end: Date(timeIntervalSince1970: 3600)
        )
    }
}
