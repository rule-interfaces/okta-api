public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformConditionEvaluatorPlatform: Hashable, Sendable, JSON.Coded {
        public var os: Okta.PlatformConditionEvaluatorPlatformOperatingSystem?
        public var type: Okta.PlatformConditionEvaluatorPlatform.TypeValue?

        public init(os: Okta.PlatformConditionEvaluatorPlatformOperatingSystem? = nil, type: Okta.PlatformConditionEvaluatorPlatform.TypeValue? = nil) {
            self.os = os
            self.type = type
        }
    }
}

extension Okta.PlatformConditionEvaluatorPlatform.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "DESKTOP": .desktop
            case "MOBILE": .mobile
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .desktop: "DESKTOP"
        case .mobile: "MOBILE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Okta.PlatformConditionEvaluatorPlatform {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case desktop
        case mobile
        case other
        case otherValue(String)
    }
}
