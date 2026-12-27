public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventHooks: EventHooks.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts3.Api.V1.EventHooks.Lifecycle { get }
            func list() async throws(Okta.Failure) -> [Okta.EventHook]
            func create(_ request: OktaContracts3.Api.V1.EventHooks.Request.Create) async throws(Okta.Failure) -> Okta.EventHook
            func get(eventHookId: String) async throws(Okta.Failure) -> Okta.EventHook
            func replace(eventHookId: String, _ request: OktaContracts3.Api.V1.EventHooks.Request.Replace) async throws(Okta.Failure) -> Okta.EventHook
            func delete(eventHookId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.EventHooks: HTTP.Interface {}

extension OktaContracts3.Api.V1.EventHooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/eventHooks"
    }
}

extension OktaContracts3.Api.V1.EventHooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/eventHooks"
        HTTP.Body.json(OktaContracts3.Api.V1.EventHooks.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.EventHooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/eventHooks"
        \.eventHookId
    }
}

extension OktaContracts3.Api.V1.EventHooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/eventHooks"
        \.eventHookId
        HTTP.Body.json(OktaContracts3.Api.V1.EventHooks.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.EventHooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/eventHooks"
        \.eventHookId
    }
}

extension OktaContracts3.Api.V1.EventHooks {
    public enum Request {}
}

extension OktaContracts3.Api.V1.EventHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var channel: Okta.EventHookChannel
        public var events: Okta.EventSubscriptions
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: OktaContracts3.Api.V1.EventHooks.Request.Create.Status?
        @Named("verificationStatus")
        public var verificationStatus: OktaContracts3.Api.V1.EventHooks.Request.Create.VerificationStatus?
        @Named("_links")
        public var links: OktaContracts3.Api.V1.EventHooks.Request.Create.Links?

        public init(
            channel: Okta.EventHookChannel,
            events: Okta.EventSubscriptions,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: OktaContracts3.Api.V1.EventHooks.Request.Create.Status? = nil,
            verificationStatus: OktaContracts3.Api.V1.EventHooks.Request.Create.VerificationStatus? = nil,
            links: OktaContracts3.Api.V1.EventHooks.Request.Create.Links? = nil
        ) {
            self.channel = channel
            self.events = events
            self.name = name
            self.created = created
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.status = status
            self.verificationStatus = verificationStatus
            self.links = links
        }
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var channel: Okta.EventHookChannel
        public var events: Okta.EventSubscriptions
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: OktaContracts3.Api.V1.EventHooks.Request.Replace.Status?
        @Named("verificationStatus")
        public var verificationStatus: OktaContracts3.Api.V1.EventHooks.Request.Replace.VerificationStatus?
        @Named("_links")
        public var links: OktaContracts3.Api.V1.EventHooks.Request.Replace.Links?

        public init(
            channel: Okta.EventHookChannel,
            events: Okta.EventSubscriptions,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: OktaContracts3.Api.V1.EventHooks.Request.Replace.Status? = nil,
            verificationStatus: OktaContracts3.Api.V1.EventHooks.Request.Replace.VerificationStatus? = nil,
            links: OktaContracts3.Api.V1.EventHooks.Request.Replace.Links? = nil
        ) {
            self.channel = channel
            self.events = events
            self.name = name
            self.created = created
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.status = status
            self.verificationStatus = verificationStatus
            self.links = links
        }
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Create.Status {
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

extension OktaContracts3.Api.V1.EventHooks.Request.Create.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNVERIFIED": .unverified
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "UNVERIFIED"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Create {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var deactivate: Okta.HrefObject?
        public var verify: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, deactivate: Okta.HrefObject? = nil, verify: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.deactivate = deactivate
            self.verify = verify
        }
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Replace.Status {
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

extension OktaContracts3.Api.V1.EventHooks.Request.Replace.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNVERIFIED": .unverified
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "UNVERIFIED"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Replace {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension OktaContracts3.Api.V1.EventHooks.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var deactivate: Okta.HrefObject?
        public var verify: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, deactivate: Okta.HrefObject? = nil, verify: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.deactivate = deactivate
            self.verify = verify
        }
    }
}
