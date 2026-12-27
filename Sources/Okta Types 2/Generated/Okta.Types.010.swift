public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ScopeConsentGrant: Hashable, Sendable, JSON.Coded {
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
        public var source: Okta.OAuth2ScopeConsentGrant.Source?
        public var status: Okta.OAuth2ScopeConsentGrant.Status?
        @Named("userId")
        public var userId: String?
        @Named("_embedded")
        public var embedded: Okta.OAuth2ScopeConsentGrant.Embedded?
        @Named("_links")
        public var links: Okta.OAuth2ScopeConsentGrant.Links?

        public init(
            issuer: String,
            scopeId: String,
            clientId: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Okta.OAuth2Actor? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            source: Okta.OAuth2ScopeConsentGrant.Source? = nil,
            status: Okta.OAuth2ScopeConsentGrant.Status? = nil,
            userId: String? = nil,
            embedded: Okta.OAuth2ScopeConsentGrant.Embedded? = nil,
            links: Okta.OAuth2ScopeConsentGrant.Links? = nil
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

extension Okta.OAuth2ScopeConsentGrant.Source {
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

extension Okta.OAuth2ScopeConsentGrant.Status {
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

extension Okta.OAuth2ScopeConsentGrant.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Okta.OAuth2ScopeConsentGrant {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case endUser
        case other(String)
    }
}

extension Okta.OAuth2ScopeConsentGrant {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case revoked
        case other(String)
    }
}

extension Okta.OAuth2ScopeConsentGrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var scope: Okta.OAuth2ScopeConsentGrant.Embedded.Scope?

        public init(scope: Okta.OAuth2ScopeConsentGrant.Embedded.Scope? = nil) {
            self.scope = scope
        }
    }
}

extension Okta.OAuth2ScopeConsentGrant {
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
