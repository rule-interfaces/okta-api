public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceSignalCollectionPlatformConditionEvaluatorPlatform: Hashable, Sendable, JSON.Coded {
        public var os: Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatformOperatingSystem?
        public var type: Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform.TypeValue?

        public init(os: Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatformOperatingSystem? = nil, type: Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform.TypeValue? = nil) {
            self.os = os
            self.type = type
        }
    }
}

extension Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DESKTOP": .desktop
            case "MOBILE": .mobile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desktop: "DESKTOP"
        case .mobile: "MOBILE"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case other(String)
    }
}
