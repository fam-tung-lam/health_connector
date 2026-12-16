import Foundation

extension HealthKitUsageDescriptionDto {
    /// Returns the non-empty HealthKit usage descriptions in the app bundle.
    static func declared(in bundle: Bundle) -> [Self] {
        let descriptions: [Self] = [.share, .update]
        return descriptions.filter { description in
            guard let value = bundle.object(forInfoDictionaryKey: description.infoPlistKey) as? String else {
                return false
            }
            return !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    }

    private var infoPlistKey: String {
        switch self {
        case .share: "NSHealthShareUsageDescription"
        case .update: "NSHealthUpdateUsageDescription"
        }
    }
}
