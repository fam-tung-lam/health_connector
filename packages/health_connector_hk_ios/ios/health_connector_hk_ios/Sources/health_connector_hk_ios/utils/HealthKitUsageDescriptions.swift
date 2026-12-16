import Foundation

/// Snapshot of the HealthKit usage descriptions declared by the host app.
struct HealthKitUsageDescriptions {
    private enum Key {
        static let read = "NSHealthShareUsageDescription"
        static let write = "NSHealthUpdateUsageDescription"
    }

    let hasReadDescription: Bool
    let hasWriteDescription: Bool

    init(bundle: Bundle) {
        hasReadDescription = Self.hasDescription(for: Key.read, in: bundle)
        hasWriteDescription = Self.hasDescription(for: Key.write, in: bundle)
    }

    func validate(_ access: PermissionAccessTypeDto) throws {
        try validate(read: access == .read, write: access == .write)
    }

    func validate(read: Bool, write: Bool) throws {
        var missingKeys: [String] = []

        if read, !hasReadDescription {
            missingKeys.append(Key.read)
        }
        if write, !hasWriteDescription {
            missingKeys.append(Key.write)
        }

        guard missingKeys.isEmpty else {
            let keys = missingKeys.joined(separator: ", ")
            throw HealthConnectorError.permissionNotDeclared(
                message: "Missing Info.plist keys: \(keys)",
                context: ["missing_keys": keys]
            )
        }
    }

    private static func hasDescription(for key: String, in bundle: Bundle) -> Bool {
        guard let value = bundle.object(forInfoDictionaryKey: key) as? String else {
            return false
        }
        return !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
