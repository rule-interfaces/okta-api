import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var rules: OktaContracts3.Api.V1.Groups.Rules { get }
            var apps: OktaContracts3.Api.V1.Groups.Apps { get }
            var owners: OktaContracts3.Api.V1.Groups.Owners { get }
            var roles: OktaContracts3.Api.V1.Groups.Roles { get }
            var users: OktaContracts3.Api.V1.Groups.Users { get }
            func list(_ query: OktaContracts3.Api.V1.Groups.Request.ListQuery) async throws(Okta.Failure) -> [Okta.Group]
            func create(_ request: OktaContracts3.Api.V1.Groups.Request.Create) async throws(Okta.Failure) -> Okta.Group
            func get(groupId: String) async throws(Okta.Failure) -> Okta.Group
            func replace(groupId: String, _ request: OktaContracts3.Api.V1.Groups.Request.Replace) async throws(Okta.Failure) -> Okta.Group
            func delete(groupId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/groups"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/groups"
        HTTP.Body.json(OktaContracts3.Api.V1.Groups.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/groups/rules")
        "api/v1/groups"
        \.groupId
    }
}

extension OktaContracts3.Api.V1.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/groups"
        \.groupId
        HTTP.Body.json(OktaContracts3.Api.V1.Groups.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups"
        \.groupId
    }
}

extension OktaContracts3.Api.V1.Groups {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var filter: String?
        public var q: String?
        public var after: String?
        public var limit: Int32?
        public var expand: String?
        @Named("sortBy")
        public var sortBy: String?
        @Named("sortOrder")
        public var sortOrder: String?

        public init(search: String? = nil, filter: String? = nil, q: String? = nil, after: String? = nil, limit: Int32? = nil, expand: String? = nil, sortBy: String? = nil, sortOrder: String? = nil) {
            self.search = search
            self.filter = filter
            self.q = q
            self.after = after
            self.limit = limit
            self.expand = expand
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.OktaUserGroupProfile?

        public init(profile: Okta.OktaUserGroupProfile? = nil) {
            self.profile = profile
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.OktaUserGroupProfile?

        public init(profile: Okta.OktaUserGroupProfile? = nil) {
            self.profile = profile
        }
    }
}
