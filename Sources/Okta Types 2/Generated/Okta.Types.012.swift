public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2RefreshToken: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuer: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var status: Okta.OAuth2RefreshToken.Status?
        @Named("userId")
        public var userId: String?
        @Named("_embedded")
        public var embedded: Okta.OAuth2RefreshToken.Embedded?
        @Named("_links")
        public var links: Okta.OAuth2RefreshToken.Links?

        public init(
            clientId: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuer: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil,
            status: Okta.OAuth2RefreshToken.Status? = nil,
            userId: String? = nil,
            embedded: Okta.OAuth2RefreshToken.Embedded? = nil,
            links: Okta.OAuth2RefreshToken.Links? = nil
        ) {
            self.clientId = clientId
            self.created = created
            self.expiresAt = expiresAt
            self.id = id
            self.issuer = issuer
            self.lastUpdated = lastUpdated
            self.scopes = scopes
            self.status = status
            self.userId = userId
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.OAuth2RefreshToken.Status {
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

extension Okta.OAuth2RefreshToken.Links.Revoke {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hints: Hashable, Sendable, JSON.Coded {
        public var allow: JSON?

        public init(allow: JSON? = nil) {
            self.allow = allow
        }
    }
}

extension Okta.OAuth2RefreshToken.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var hints: Okta.OAuth2RefreshToken.Links.Revoke.Hints?

        public init(href: String? = nil, hints: Okta.OAuth2RefreshToken.Links.Revoke.Hints? = nil) {
            self.href = href
            self.hints = hints
        }
    }
}

extension Okta.OAuth2RefreshToken {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case revoked
        case other(String)
    }
}

extension Okta.OAuth2RefreshToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var scopes: [Okta.OAuth2RefreshTokenScope]?

        public init(scopes: [Okta.OAuth2RefreshTokenScope]? = nil) {
            self.scopes = scopes
        }
    }
}

extension Okta.OAuth2RefreshToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var app: Okta.AppResourceHrefObject?
        public var revoke: Okta.OAuth2RefreshToken.Links.Revoke?
        public var client: Okta.AppResourceHrefObject?
        public var user: Okta.UserResourceHrefObject?
        @Named("authorizationServer")
        public var authorizationServer: Okta.AuthorizationServerResourceHrefObject?

        public init(
            self _self: Okta.HrefObjectSelfLink? = nil,
            app: Okta.AppResourceHrefObject? = nil,
            revoke: Okta.OAuth2RefreshToken.Links.Revoke? = nil,
            client: Okta.AppResourceHrefObject? = nil,
            user: Okta.UserResourceHrefObject? = nil,
            authorizationServer: Okta.AuthorizationServerResourceHrefObject? = nil
        ) {
            self.`self` = _self
            self.app = app
            self.revoke = revoke
            self.client = client
            self.user = user
            self.authorizationServer = authorizationServer
        }
    }
}
