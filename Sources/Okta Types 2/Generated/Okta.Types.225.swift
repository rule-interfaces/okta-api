public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformConditionEvaluatorPlatformOperatingSystem: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var type: Okta.PlatformConditionEvaluatorPlatformOperatingSystem.TypeValue?
        public var version: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion?

        public init(
            expression: String? = nil,
            type: Okta.PlatformConditionEvaluatorPlatformOperatingSystem.TypeValue? = nil,
            version: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion? = nil
        ) {
            self.expression = expression
            self.type = type
            self.version = version
        }
    }
}

extension Okta.PlatformConditionEvaluatorPlatformOperatingSystem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "ANY": .any
            case "CHROMEOS": .chromeos
            case "IOS": .ios
            case "MACOS": .macos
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
        case .macos: "MACOS"
        case .other: "OTHER"
        case .windows: "WINDOWS"
        case .linux: "LINUX"
        case .otherValue(let value): value
        }
    }
}

extension Okta.PlatformConditionEvaluatorPlatformOperatingSystem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case any
        case chromeos
        case ios
        case macos
        case other
        case windows
        case linux
        case otherValue(String)
    }
}
