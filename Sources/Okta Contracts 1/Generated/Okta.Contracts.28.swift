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

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            func list(appId: String, _ query: OktaContracts1.Api.V1.Apps.Grants.Request.ListQuery) async throws(Okta.Failure) -> [Okta.OAuth2ScopeConsentGrant]
            func create(appId: String, _ request: OktaContracts1.Api.V1.Apps.Grants.Request.Create) async throws(Okta.Failure) -> Okta.OAuth2ScopeConsentGrant
            func get(appId: String, grantId: String, _ query: OktaContracts1.Api.V1.Apps.Grants.Request.GetQuery) async throws(Okta.Failure) -> Okta.OAuth2ScopeConsentGrant
            func delete(appId: String, grantId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Grants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "grants"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Grants.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "grants"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Grants.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "grants"
        \.grantId
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Grants.Request.GetQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "grants"
        \.grantId
    }
}

extension OktaContracts1.Api.V1.Apps.Grants {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        @Named("scopeId")
        public var scopeId: String
        @Named("clientId")
        public var clientId: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBy")
        public var createdBy: Okta.OAuth2Actor?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Source?
        public var status: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Status?
        @Named("userId")
        public var userId: String?
        @Named("_embedded")
        public var embedded: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Embedded?
        @Named("_links")
        public var links: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Links?

        public init(
            issuer: String,
            scopeId: String,
            clientId: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Okta.OAuth2Actor? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            source: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Source? = nil,
            status: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Status? = nil,
            userId: String? = nil,
            embedded: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Embedded? = nil,
            links: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Links? = nil
        ) {
            self.issuer = issuer
            self.scopeId = scopeId
            self.clientId = clientId
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.lastUpdated = lastUpdated
            self.source = source
            self.status = status
            self.userId = userId
            self.embedded = embedded
            self.links = links
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "END_USER": .endUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .endUser: "END_USER"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "REVOKED": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .revoked: "REVOKED"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request.Create.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case endUser
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case revoked
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var scope: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Embedded.Scope?

        public init(scope: OktaContracts1.Api.V1.Apps.Grants.Request.Create.Embedded.Scope? = nil) {
            self.scope = scope
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Grants.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var app: Okta.AppResourceHrefObject?
        public var client: Okta.AppResourceHrefObject?
        public var scope: Okta.ScopeResourceHrefObject?
        public var user: Okta.UserResourceHrefObject?
        @Named("authorizationServer")
        public var authorizationServer: Okta.AuthorizationServerResourceHrefObject?

        public init(
            self _self: Okta.HrefObjectSelfLink? = nil,
            app: Okta.AppResourceHrefObject? = nil,
            client: Okta.AppResourceHrefObject? = nil,
            scope: Okta.ScopeResourceHrefObject? = nil,
            user: Okta.UserResourceHrefObject? = nil,
            authorizationServer: Okta.AuthorizationServerResourceHrefObject? = nil
        ) {
            self.`self` = _self
            self.app = app
            self.client = client
            self.scope = scope
            self.user = user
            self.authorizationServer = authorizationServer
        }
    }
}
