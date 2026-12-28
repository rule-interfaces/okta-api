public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaAttributeMaster: Hashable, Sendable, JSON.Coded {
        public var priority: [Okta.UserSchemaAttributeMasterPriority]?
        public var type: Okta.UserSchemaAttributeMaster.TypeValue?

        public init(priority: [Okta.UserSchemaAttributeMasterPriority]? = nil, type: Okta.UserSchemaAttributeMaster.TypeValue? = nil) {
            self.priority = priority
            self.type = type
        }
    }
}

extension Okta.UserSchemaAttributeMaster.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OKTA": .okta
            case "OVERRIDE": .override
            case "PROFILE_MASTER": .profileMaster
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .okta: "OKTA"
        case .override: "OVERRIDE"
        case .profileMaster: "PROFILE_MASTER"
        case .other(let value): value
        }
    }
}

extension Okta.UserSchemaAttributeMaster {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case okta
        case override
        case profileMaster
        case other(String)
    }
}
