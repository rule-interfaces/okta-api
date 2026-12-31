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
    public struct IPNetworkZone: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Okta.IPNetworkZone.TypeValue
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Okta.IPNetworkZone.Status?
        public var system: Bool?
        public var usage: Okta.IPNetworkZone.Usage?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?
        @Named("useAsExemptList")
        public var useAsExemptList: Bool?
        public var gateways: [Okta.NetworkZoneAddress]?
        public var proxies: [Okta.NetworkZoneAddress]?

        public init(
            name: String,
            type: Okta.IPNetworkZone.TypeValue,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Okta.IPNetworkZone.Status? = nil,
            system: Bool? = nil,
            usage: Okta.IPNetworkZone.Usage? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil,
            useAsExemptList: Bool? = nil,
            gateways: [Okta.NetworkZoneAddress]? = nil,
            proxies: [Okta.NetworkZoneAddress]? = nil
        ) {
            self.name = name
            self.type = type
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.status = status
            self.system = system
            self.usage = usage
            self.links = links
            self.useAsExemptList = useAsExemptList
            self.gateways = gateways
            self.proxies = proxies
        }
    }
}

extension Okta.IPNetworkZone.Status {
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

extension Okta.IPNetworkZone.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMIC": .dynamic
            case "IP": .ip
            case "DYNAMIC_V2": .dynamicV2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamic: "DYNAMIC"
        case .ip: "IP"
        case .dynamicV2: "DYNAMIC_V2"
        case .other(let value): value
        }
    }
}

extension Okta.IPNetworkZone.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKLIST": .blocklist
            case "POLICY": .policy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocklist: "BLOCKLIST"
        case .policy: "POLICY"
        case .other(let value): value
        }
    }
}

extension Okta.IPNetworkZone {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.IPNetworkZone {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamic
        case ip
        case dynamicV2
        case other(String)
    }
}

extension Okta.IPNetworkZone {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocklist
        case policy
        case other(String)
    }
}
