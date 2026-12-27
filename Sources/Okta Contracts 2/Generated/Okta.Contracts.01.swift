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
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssociatedServers: AssociatedServers.Interface, Sendable {
        public protocol Interface {
            func list(authServerId: String, _ query: OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request.ListQuery) async throws(Okta.Failure) -> [Okta.AuthorizationServer]
            func create(authServerId: String, _ request: OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request.Create) async throws(Okta.Failure) -> [Okta.AuthorizationServer]
            func delete(authServerId: String, associatedServerId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "associatedServers"
        HTTP.Query.form(OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request.ListQuery.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "associatedServers"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "associatedServers"
        \.associatedServerId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var trusted: Bool?
        public var q: String?
        public var limit: Int32?
        public var after: String?

        public init(trusted: Bool? = nil, q: String? = nil, limit: Int32? = nil, after: String? = nil) {
            self.trusted = trusted
            self.q = q
            self.limit = limit
            self.after = after
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var trusted: [String]?

        public init(trusted: [String]? = nil) {
            self.trusted = trusted
        }
    }
}
