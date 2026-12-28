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
    public struct GroupRule: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.GroupRuleAction?
        public var conditions: Okta.GroupRuleConditions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Okta.GroupRule.Status?
        public var type: String?
        @Named("_embedded")
        public var embedded: Okta.GroupRule.Embedded?

        public init(
            actions: Okta.GroupRuleAction? = nil,
            conditions: Okta.GroupRuleConditions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Okta.GroupRule.Status? = nil,
            type: String? = nil,
            embedded: Okta.GroupRule.Embedded? = nil
        ) {
            self.actions = actions
            self.conditions = conditions
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.type = type
            self.embedded = embedded
        }
    }
}

extension Okta.GroupRule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "INVALID": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .invalid: "INVALID"
        case .other(let value): value
        }
    }
}

extension Okta.GroupRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case invalid
        case other(String)
    }
}

extension Okta.GroupRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        @Named("groupIdToGroupNameMap")
        public var groupIdToGroupNameMap: [String: String]?

        public init(groupIdToGroupNameMap: [String: String]? = nil) {
            self.groupIdToGroupNameMap = groupIdToGroupNameMap
        }
    }
}
