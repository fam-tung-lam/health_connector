import Foundation

extension OperatingSystemVersion {
    /// Converts this Foundation version and the cached usage descriptions to the platform-channel DTO.
    func toHealthPlatformContextDto(usageDescriptions: [HealthKitUsageDescriptionDto]) -> HealthPlatformContextDto {
        HealthPlatformContextDto(
            majorVersion: Int64(majorVersion),
            minorVersion: Int64(minorVersion),
            patchVersion: Int64(patchVersion),
            healthKitUsageDescriptions: usageDescriptions
        )
    }
}
