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

extension OktaContracts.API.PrivilegedAccess.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OktaServiceAccounts: OktaServiceAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.ListQuery) async throws(Okta.Failure) -> [Okta.OktaManagedUserAccountResponse]
            func create(_ request: OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.Create) async throws(Okta.Failure) -> Okta.OktaManagedUserAccountResponse
            func get(id: String) async throws(Okta.Failure) -> Okta.OktaManagedUserAccountResponse
            func update(id: String, _ request: OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.Update) async throws(Okta.Failure) -> Okta.OktaManagedUserAccountResponse
            func delete(id: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts: HTTP.Interface {}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "privileged-access/api/v1/okta-service-accounts"
        HTTP.Query.form(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.ListQuery.self)
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "privileged-access/api/v1/okta-service-accounts"
        HTTP.Body.json(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.Create.self)
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "privileged-access/api/v1/okta-service-accounts"
        \.id
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "privileged-access/api/v1/okta-service-accounts"
        \.id
        HTTP.Body.json(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.Update.self)
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "privileged-access/api/v1/okta-service-accounts"
        \.id
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts {
    public enum Request {}
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var match: String?

        public init(limit: Int64? = nil, after: String? = nil, match: String? = nil) {
            self.limit = limit
            self.after = after
            self.match = match
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("oktaUserId")
        public var oktaUserId: String
        public var description: String?
        @Named("ownerGroupIds")
        public var ownerGroupIds: [String]?
        @Named("ownerUserIds")
        public var ownerUserIds: [String]?

        public init(name: String, oktaUserId: String, description: String? = nil, ownerGroupIds: [String]? = nil, ownerUserIds: [String]? = nil) {
            self.name = name
            self.oktaUserId = oktaUserId
            self.description = description
            self.ownerGroupIds = ownerGroupIds
            self.ownerUserIds = ownerUserIds
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        @Named("ownerGroupIds")
        public var ownerGroupIds: [String]?
        @Named("ownerUserIds")
        public var ownerUserIds: [String]?

        public init(description: String? = nil, name: String? = nil, ownerGroupIds: [String]? = nil, ownerUserIds: [String]? = nil) {
            self.description = description
            self.name = name
            self.ownerGroupIds = ownerGroupIds
            self.ownerUserIds = ownerUserIds
        }
    }
}
