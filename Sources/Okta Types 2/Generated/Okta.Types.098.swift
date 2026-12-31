public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenRequest: Hashable, Sendable, JSON.Coded {
        @Named("cloudEventVersion")
        public var cloudEventVersion: String?
        @Named("contentType")
        public var contentType: String?
        @Named("eventId")
        public var eventId: String?
        @Named("eventTime")
        public var eventTime: String?
        @Named("eventTypeVersion")
        public var eventTypeVersion: String?
        public var data: Okta.TokenRequest.Data?
        @Named("eventType")
        public var eventType: String?
        public var source: String?

        @inline(never)
        public init(
            cloudEventVersion: String? = nil,
            contentType: String? = nil,
            eventId: String? = nil,
            eventTime: String? = nil,
            eventTypeVersion: String? = nil,
            data: Okta.TokenRequest.Data? = nil,
            eventType: String? = nil,
            source: String? = nil
        ) {
            self.cloudEventVersion = cloudEventVersion
            self.contentType = contentType
            self.eventId = eventId
            self.eventTime = eventTime
            self.eventTypeVersion = eventTypeVersion
            self.data = data
            self.eventType = eventType
            self.source = source
        }
    }
}

extension Okta.TokenRequest.Data.Context.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var login: String?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var locale: String?
        @Named("timeZone")
        public var timeZone: String?

        public init(login: String? = nil, firstName: String? = nil, lastName: String? = nil, locale: String? = nil, timeZone: String? = nil) {
            self.login = login
            self.firstName = firstName
            self.lastName = lastName
            self.locale = locale
            self.timeZone = timeZone
        }
    }
}

extension Okta.TokenRequest.Data.Context.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.HrefObject?
        public var factors: Okta.HrefObject?

        public init(groups: Okta.HrefObject? = nil, factors: Okta.HrefObject? = nil) {
            self.groups = groups
            self.factors = factors
        }
    }
}

extension Okta.TokenRequest.Data.Context.ProtocolValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginalGrant: Hashable, Sendable, JSON.Coded {
        public var authorization: Okta.TokenProtocolRequest?
        public var refreshToken: Okta.RefreshToken?

        public init(authorization: Okta.TokenProtocolRequest? = nil, refreshToken: Okta.RefreshToken? = nil) {
            self.authorization = authorization
            self.refreshToken = refreshToken
        }
    }
}

extension Okta.TokenRequest.Data.Context.ProtocolValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issuer: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.uri = uri
        }
    }
}

extension Okta.TokenRequest.Data.Context.ProtocolValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Client: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Okta.TokenRequest.Data.Context.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Okta.TokenRequest.Data.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("userId")
        public var userId: String?
        public var login: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        @Named("lastPasswordVerification")
        public var lastPasswordVerification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var amr: [String]?
        public var idp: Okta.SessionIdentityProvider?
        @Named("mfaActive")
        public var mfaActive: Bool?

        public init(
            id: String? = nil,
            userId: String? = nil,
            login: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil,
            lastPasswordVerification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            amr: [String]? = nil,
            idp: Okta.SessionIdentityProvider? = nil,
            mfaActive: Bool? = nil
        ) {
            self.id = id
            self.userId = userId
            self.login = login
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.status = status
            self.lastPasswordVerification = lastPasswordVerification
            self.amr = amr
            self.idp = idp
            self.mfaActive = mfaActive
        }
    }
}

extension Okta.TokenRequest.Data.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("passwordChanged")
        public var passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.TokenRequest.Data.Context.User.Profile?
        @Named("_links")
        public var links: Okta.TokenRequest.Data.Context.User.Links?

        public init(
            id: String? = nil,
            passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.TokenRequest.Data.Context.User.Profile? = nil,
            links: Okta.TokenRequest.Data.Context.User.Links? = nil
        ) {
            self.id = id
            self.passwordChanged = passwordChanged
            self.profile = profile
            self.links = links
        }
    }
}

extension Okta.TokenRequest.Data.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolValue: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var request: Okta.TokenProtocolRequest?
        @Named("OriginalGrant")
        public var originalGrant: Okta.TokenRequest.Data.Context.ProtocolValue.OriginalGrant?
        public var issuer: Okta.TokenRequest.Data.Context.ProtocolValue.Issuer?
        public var client: Okta.TokenRequest.Data.Context.ProtocolValue.Client?

        public init(
            type: String? = nil,
            request: Okta.TokenProtocolRequest? = nil,
            originalGrant: Okta.TokenRequest.Data.Context.ProtocolValue.OriginalGrant? = nil,
            issuer: Okta.TokenRequest.Data.Context.ProtocolValue.Issuer? = nil,
            client: Okta.TokenRequest.Data.Context.ProtocolValue.Client? = nil
        ) {
            self.type = type
            self.request = request
            self.originalGrant = originalGrant
            self.issuer = issuer
            self.client = client
        }
    }
}

extension Okta.TokenRequest.Data.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var rule: Okta.TokenRequest.Data.Context.Policy.Rule?

        public init(id: String? = nil, rule: Okta.TokenRequest.Data.Context.Policy.Rule? = nil) {
            self.id = id
            self.rule = rule
        }
    }
}

extension Okta.TokenRequest.Data.Access.Token {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lifetime: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?

        public init(expiration: Int64? = nil) {
            self.expiration = expiration
        }
    }
}

extension Okta.TokenRequest.Data.Access {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var lifetime: Okta.TokenRequest.Data.Access.Token.Lifetime?

        public init(lifetime: Okta.TokenRequest.Data.Access.Token.Lifetime? = nil) {
            self.lifetime = lifetime
        }
    }
}

extension Okta.TokenRequest.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var request: Okta.InlineHookRequestObject?
        public var session: Okta.TokenRequest.Data.Context.Session?
        public var user: Okta.TokenRequest.Data.Context.User?
        public var `protocol`: Okta.TokenRequest.Data.Context.ProtocolValue?
        public var policy: Okta.TokenRequest.Data.Context.Policy?

        @inline(never)
        public init(
            request: Okta.InlineHookRequestObject? = nil,
            session: Okta.TokenRequest.Data.Context.Session? = nil,
            user: Okta.TokenRequest.Data.Context.User? = nil,
            protocol: Okta.TokenRequest.Data.Context.ProtocolValue? = nil,
            policy: Okta.TokenRequest.Data.Context.Policy? = nil
        ) {
            self.request = request
            self.session = session
            self.user = user
            self.`protocol` = `protocol`
            self.policy = policy
        }
    }
}

extension Okta.TokenRequest.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        public var claims: JSON?
        public var token: Okta.TokenRequest.Data.Access.Token?
        public var scopes: JSON?

        public init(claims: JSON? = nil, token: Okta.TokenRequest.Data.Access.Token? = nil, scopes: JSON? = nil) {
            self.claims = claims
            self.token = token
            self.scopes = scopes
        }
    }
}

extension Okta.TokenRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var context: Okta.TokenRequest.Data.Context?
        public var identity: Okta.BaseToken?
        public var access: Okta.TokenRequest.Data.Access?
        public var refreshToken: Okta.RefreshToken?

        @inline(never)
        public init(context: Okta.TokenRequest.Data.Context? = nil, identity: Okta.BaseToken? = nil, access: Okta.TokenRequest.Data.Access? = nil, refreshToken: Okta.RefreshToken? = nil) {
            self.context = context
            self.identity = identity
            self.access = access
            self.refreshToken = refreshToken
        }
    }
}
