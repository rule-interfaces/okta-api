public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventHook: Hashable, Sendable, JSON.Coded {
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
        public var status: Okta.EventHook.Status?
        @Named("verificationStatus")
        public var verificationStatus: Okta.EventHook.VerificationStatus?
        @Named("_links")
        public var links: Okta.EventHook.Links?

        public init(
            channel: Okta.EventHookChannel,
            events: Okta.EventSubscriptions,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Okta.EventHook.Status? = nil,
            verificationStatus: Okta.EventHook.VerificationStatus? = nil,
            links: Okta.EventHook.Links? = nil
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

extension Okta.EventHook.Status {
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

extension Okta.EventHook.VerificationStatus {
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

extension Okta.EventHook {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.EventHook {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension Okta.EventHook {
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
