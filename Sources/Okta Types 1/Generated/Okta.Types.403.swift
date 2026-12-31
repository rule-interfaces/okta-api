public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceSignalCollectionPlatformConditionEvaluatorPlatformOperatingSystem: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var type: Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatformOperatingSystem.TypeValue?
        public var version: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion?

        public init(
            expression: String? = nil,
            type: Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatformOperatingSystem.TypeValue? = nil,
            version: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion? = nil
        ) {
            self.expression = expression
            self.type = type
            self.version = version
        }
    }
}

extension Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatformOperatingSystem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "CHROMEOS": .chromeos
            case "IOS": .ios
            case "MACOS": .macos
            case "WINDOWS": .windows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .chromeos: "CHROMEOS"
        case .ios: "IOS"
        case .macos: "MACOS"
        case .windows: "WINDOWS"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatformOperatingSystem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case chromeos
        case ios
        case macos
        case windows
        case other(String)
    }
}
