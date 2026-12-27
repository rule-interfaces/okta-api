import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realms: Realms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts5.Api.V1.Realms.Request.ListQuery) async throws(Okta.Failure) -> [Okta.Realm]
            func create(_ request: OktaContracts5.Api.V1.Realms.Request.Create) async throws(Okta.Failure) -> Okta.Realm
            func get(realmId: String) async throws(Okta.Failure) -> Okta.Realm
            func replace(realmId: String, _ request: OktaContracts5.Api.V1.Realms.Request.Replace) async throws(Okta.Failure) -> Okta.Realm
            func delete(realmId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Realms: HTTP.Interface {}

extension OktaContracts5.Api.V1.Realms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/realms"
        HTTP.Query.form(OktaContracts5.Api.V1.Realms.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Realms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/realms"
        HTTP.Body.json(OktaContracts5.Api.V1.Realms.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Realms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/realms"
        \.realmId
    }
}

extension OktaContracts5.Api.V1.Realms.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/realms"
        \.realmId
        HTTP.Body.json(OktaContracts5.Api.V1.Realms.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.Realms.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/realms"
        \.realmId
    }
}

extension OktaContracts5.Api.V1.Realms {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Realms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var after: String?
        public var search: String?
        @Named("sortBy")
        public var sortBy: String?
        @Named("sortOrder")
        public var sortOrder: String?

        public init(limit: Int32? = nil, after: String? = nil, search: String? = nil, sortBy: String? = nil, sortOrder: String? = nil) {
            self.limit = limit
            self.after = after
            self.search = search
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension OktaContracts5.Api.V1.Realms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.RealmProfile?

        public init(profile: Okta.RealmProfile? = nil) {
            self.profile = profile
        }
    }
}

extension OktaContracts5.Api.V1.Realms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.RealmProfile?

        public init(profile: Okta.RealmProfile? = nil) {
            self.profile = profile
        }
    }
}
