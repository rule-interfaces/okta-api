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
    public struct RealmAssignment: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.Actions?
        public var conditions: Okta.Conditions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domains: [String]?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var priority: Int64?
        public var status: Okta.RealmAssignment.Status?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            actions: Okta.Actions? = nil,
            conditions: Okta.Conditions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domains: [String]? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            status: Okta.RealmAssignment.Status? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.actions = actions
            self.conditions = conditions
            self.created = created
            self.domains = domains
            self.id = id
            self.isDefault = isDefault
            self.lastUpdated = lastUpdated
            self.name = name
            self.priority = priority
            self.status = status
            self.links = links
        }
    }
}

extension Okta.RealmAssignment.Status {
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

extension Okta.RealmAssignment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
