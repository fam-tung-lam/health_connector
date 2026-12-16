import Foundation

extension OperatingSystemVersion {
    /// Converts this Foundation version and the cached usage descriptions to the platform-channel DTO.
    func toOperatingSystemInfoDto(usageDescriptions: [HealthKitUsageDescriptionDto]) -> OperatingSystemInfoDto {
        OperatingSystemInfoDto(
            majorVersion: Int64(majorVersion),
            minorVersion: Int64(minorVersion),
            patchVersion: Int64(patchVersion),
            healthKitUsageDescriptions: usageDescriptions
        )
    }
}
