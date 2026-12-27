public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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

extension OktaContracts3.Api.V1.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts3.Api.V1.Groups.Rules.Lifecycle { get }
            func list(_ query: OktaContracts3.Api.V1.Groups.Rules.Request.ListQuery) async throws(Okta.Failure) -> [Okta.GroupRule]
            func create(_ request: OktaContracts3.Api.V1.Groups.Rules.Request.Create) async throws(Okta.Failure) -> Okta.GroupRule
            func get(groupRuleId: String, _ query: OktaContracts3.Api.V1.Groups.Rules.Request.GetQuery) async throws(Okta.Failure) -> Okta.GroupRule
            func replace(groupRuleId: String, _ request: OktaContracts3.Api.V1.Groups.Rules.Request.Replace) async throws(Okta.Failure) -> Okta.GroupRule
            func delete(groupRuleId: String, _ query: OktaContracts3.Api.V1.Groups.Rules.Request.DeleteQuery) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Rules: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/groups/rules"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Rules.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/groups/rules"
        HTTP.Body.json(OktaContracts3.Api.V1.Groups.Rules.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/groups/rules"
        \.groupRuleId
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Rules.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/groups/rules"
        \.groupRuleId
        HTTP.Body.json(OktaContracts3.Api.V1.Groups.Rules.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups/rules"
        \.groupRuleId
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Rules.Request.DeleteQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Rules {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var after: String?
        public var search: String?
        public var expand: String?

        public init(limit: Int32? = nil, after: String? = nil, search: String? = nil, expand: String? = nil) {
            self.limit = limit
            self.after = after
            self.search = search
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.GroupRuleAction?
        public var conditions: Okta.GroupRuleConditions?
        public var name: String?
        public var type: String?

        public init(actions: Okta.GroupRuleAction? = nil, conditions: Okta.GroupRuleConditions? = nil, name: String? = nil, type: String? = nil) {
            self.actions = actions
            self.conditions = conditions
            self.name = name
            self.type = type
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.GroupRuleAction?
        public var conditions: Okta.GroupRuleConditions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: OktaContracts3.Api.V1.Groups.Rules.Request.Replace.Status?
        public var type: String?
        @Named("_embedded")
        public var embedded: OktaContracts3.Api.V1.Groups.Rules.Request.Replace.Embedded?

        public init(
            actions: Okta.GroupRuleAction? = nil,
            conditions: Okta.GroupRuleConditions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: OktaContracts3.Api.V1.Groups.Rules.Request.Replace.Status? = nil,
            type: String? = nil,
            embedded: OktaContracts3.Api.V1.Groups.Rules.Request.Replace.Embedded? = nil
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

extension OktaContracts3.Api.V1.Groups.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("removeUsers")
        public var removeUsers: Bool?

        public init(removeUsers: Bool? = nil) {
            self.removeUsers = removeUsers
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Request.Replace.Status {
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

extension OktaContracts3.Api.V1.Groups.Rules.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case invalid
        case other(String)
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        @Named("groupIdToGroupNameMap")
        public var groupIdToGroupNameMap: [String: String]?

        public init(groupIdToGroupNameMap: [String: String]? = nil) {
            self.groupIdToGroupNameMap = groupIdToGroupNameMap
        }
    }
}
