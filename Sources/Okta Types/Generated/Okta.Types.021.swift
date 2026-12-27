import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2Claim: Hashable, Sendable, JSON.Coded {
        @Named("alwaysIncludeInToken")
        public var alwaysIncludeInToken: Bool?
        @Named("claimType")
        public var claimType: Okta.OAuth2Claim.ClaimType?
        public var conditions: Okta.OAuth2ClaimConditions?
        public var groupFilterType: Okta.OAuth2Claim.GroupFilterType?
        public var id: String?
        public var name: String?
        public var status: Okta.OAuth2Claim.Status?
        public var system: Bool?
        public var value: String?
        @Named("valueType")
        public var valueType: Okta.OAuth2Claim.ValueType?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            alwaysIncludeInToken: Bool? = nil,
            claimType: Okta.OAuth2Claim.ClaimType? = nil,
            conditions: Okta.OAuth2ClaimConditions? = nil,
            groupFilterType: Okta.OAuth2Claim.GroupFilterType? = nil,
            id: String? = nil,
            name: String? = nil,
            status: Okta.OAuth2Claim.Status? = nil,
            system: Bool? = nil,
            value: String? = nil,
            valueType: Okta.OAuth2Claim.ValueType? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.alwaysIncludeInToken = alwaysIncludeInToken
            self.claimType = claimType
            self.conditions = conditions
            self.groupFilterType = groupFilterType
            self.id = id
            self.name = name
            self.status = status
            self.system = system
            self.value = value
            self.valueType = valueType
            self.links = links
        }
    }
}

extension Okta.OAuth2Claim.ClaimType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IDENTITY": .identity
            case "RESOURCE": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identity: "IDENTITY"
        case .resource: "RESOURCE"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2Claim.GroupFilterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTAINS": .contains
            case "EQUALS": .equals
            case "REGEX": .regex
            case "STARTS_WITH": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "CONTAINS"
        case .equals: "EQUALS"
        case .regex: "REGEX"
        case .startsWith: "STARTS_WITH"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2Claim.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2Claim.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPRESSION": .expression
            case "GROUPS": .groups
            case "SYSTEM": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expression: "EXPRESSION"
        case .groups: "GROUPS"
        case .system: "SYSTEM"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2Claim {
    public enum ClaimType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identity
        case resource
        case other(String)
    }
}

extension Okta.OAuth2Claim {
    public enum GroupFilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case equals
        case regex
        case startsWith
        case other(String)
    }
}

extension Okta.OAuth2Claim {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.OAuth2Claim {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expression
        case groups
        case system
        case other(String)
    }
}
