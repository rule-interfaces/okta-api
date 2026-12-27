public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdpDiscoveryPlatformConditionEvaluatorPlatformOperatingSystem: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var type: Okta.IdpDiscoveryPlatformConditionEvaluatorPlatformOperatingSystem.TypeValue?
        public var version: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion?

        public init(
            expression: String? = nil,
            type: Okta.IdpDiscoveryPlatformConditionEvaluatorPlatformOperatingSystem.TypeValue? = nil,
            version: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion? = nil
        ) {
            self.expression = expression
            self.type = type
            self.version = version
        }
    }
}

extension Okta.IdpDiscoveryPlatformConditionEvaluatorPlatformOperatingSystem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "ANY": .any
            case "CHROMEOS": .chromeos
            case "IOS": .ios
            case "OSX": .osx
            case "OTHER": .other
            case "WINDOWS": .windows
            case "LINUX": .linux
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .any: "ANY"
        case .chromeos: "CHROMEOS"
        case .ios: "IOS"
        case .osx: "OSX"
        case .other: "OTHER"
        case .windows: "WINDOWS"
        case .linux: "LINUX"
        case .otherValue(let value): value
        }
    }
}

extension Okta.IdpDiscoveryPlatformConditionEvaluatorPlatformOperatingSystem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case any
        case chromeos
        case ios
        case osx
        case other
        case windows
        case linux
        case otherValue(String)
    }
}
