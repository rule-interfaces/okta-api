import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BehaviorRuleAnomalousIP: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Okta.BehaviorRuleAnomalousIP.TypeValue
        public var created: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var status: Okta.BehaviorRuleAnomalousIP.Status?
        @Named("_link")
        public var link: Okta.LinksSelf?
        public var settings: Okta.BehaviorRuleSettingsAnomalousIP?

        public init(
            name: String,
            type: Okta.BehaviorRuleAnomalousIP.TypeValue,
            created: String? = nil,
            id: String? = nil,
            lastUpdated: String? = nil,
            status: Okta.BehaviorRuleAnomalousIP.Status? = nil,
            link: Okta.LinksSelf? = nil,
            settings: Okta.BehaviorRuleSettingsAnomalousIP? = nil
        ) {
            self.name = name
            self.type = type
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.status = status
            self.link = link
            self.settings = settings
        }
    }
}

extension Okta.BehaviorRuleAnomalousIP.Status {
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

extension Okta.BehaviorRuleAnomalousIP.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANOMALOUS_DEVICE": .anomalousDevice
            case "ANOMALOUS_IP": .anomalousIp
            case "ANOMALOUS_LOCATION": .anomalousLocation
            case "VELOCITY": .velocity
            case "ANOMALOUS_ASN": .anomalousAsn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anomalousDevice: "ANOMALOUS_DEVICE"
        case .anomalousIp: "ANOMALOUS_IP"
        case .anomalousLocation: "ANOMALOUS_LOCATION"
        case .velocity: "VELOCITY"
        case .anomalousAsn: "ANOMALOUS_ASN"
        case .other(let value): value
        }
    }
}

extension Okta.BehaviorRuleAnomalousIP {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.BehaviorRuleAnomalousIP {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anomalousDevice
        case anomalousIp
        case anomalousLocation
        case velocity
        case anomalousAsn
        case other(String)
    }
}
