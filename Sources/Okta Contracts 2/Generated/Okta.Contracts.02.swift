import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Claims: Claims.Interface, Sendable {
        public protocol Interface {
            func list(authServerId: String) async throws(Okta.Failure) -> [Okta.OAuth2Claim]
            func create(authServerId: String, _ request: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create) async throws(Okta.Failure) -> Okta.OAuth2Claim
            func get(authServerId: String, claimId: String) async throws(Okta.Failure) -> Okta.OAuth2Claim
            func replace(authServerId: String, claimId: String, _ request: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace) async throws(Okta.Failure) -> Okta.OAuth2Claim
            func delete(authServerId: String, claimId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "claims"
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "claims"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "claims"
        \.claimId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authorizationServers"
        \.authServerId
        "claims"
        \.claimId
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "claims"
        \.claimId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("alwaysIncludeInToken")
        public var alwaysIncludeInToken: Bool?
        @Named("claimType")
        public var claimType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ClaimType?
        public var conditions: Okta.OAuth2ClaimConditions?
        public var groupFilterType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.GroupFilterType?
        public var id: String?
        public var name: String?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.Status?
        public var system: Bool?
        public var value: String?
        @Named("valueType")
        public var valueType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ValueType?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            alwaysIncludeInToken: Bool? = nil,
            claimType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ClaimType? = nil,
            conditions: Okta.OAuth2ClaimConditions? = nil,
            groupFilterType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.GroupFilterType? = nil,
            id: String? = nil,
            name: String? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.Status? = nil,
            system: Bool? = nil,
            value: String? = nil,
            valueType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ValueType? = nil,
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("alwaysIncludeInToken")
        public var alwaysIncludeInToken: Bool?
        @Named("claimType")
        public var claimType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ClaimType?
        public var conditions: Okta.OAuth2ClaimConditions?
        public var groupFilterType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.GroupFilterType?
        public var id: String?
        public var name: String?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.Status?
        public var system: Bool?
        public var value: String?
        @Named("valueType")
        public var valueType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ValueType?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            alwaysIncludeInToken: Bool? = nil,
            claimType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ClaimType? = nil,
            conditions: Okta.OAuth2ClaimConditions? = nil,
            groupFilterType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.GroupFilterType? = nil,
            id: String? = nil,
            name: String? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.Status? = nil,
            system: Bool? = nil,
            value: String? = nil,
            valueType: OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ValueType? = nil,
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ClaimType {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.GroupFilterType {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create.ValueType {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create {
    public enum ClaimType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identity
        case resource
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create {
    public enum GroupFilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case equals
        case regex
        case startsWith
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Create {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expression
        case groups
        case system
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ClaimType {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.GroupFilterType {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace.ValueType {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace {
    public enum ClaimType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identity
        case resource
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace {
    public enum GroupFilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case equals
        case regex
        case startsWith
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Claims.Request.Replace {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expression
        case groups
        case system
        case other(String)
    }
}
