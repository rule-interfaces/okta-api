public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLPayloadExecute: Hashable, Sendable, JSON.Coded {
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
        public var data: Okta.SAMLPayloadExecute.Data?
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
            data: Okta.SAMLPayloadExecute.Data? = nil,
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

extension Okta.SAMLPayloadExecute.Data.Context.User {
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

extension Okta.SAMLPayloadExecute.Data.Context.User {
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

extension Okta.SAMLPayloadExecute.Data.Context.ProtocolValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issuer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var uri: String?

        public init(id: String? = nil, name: String? = nil, uri: String? = nil) {
            self.id = id
            self.name = name
            self.uri = uri
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Context {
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

extension Okta.SAMLPayloadExecute.Data.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("passwordChanged")
        public var passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.SAMLPayloadExecute.Data.Context.User.Profile?
        @Named("_links")
        public var links: Okta.SAMLPayloadExecute.Data.Context.User.Links?

        public init(
            id: String? = nil,
            passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.SAMLPayloadExecute.Data.Context.User.Profile? = nil,
            links: Okta.SAMLPayloadExecute.Data.Context.User.Links? = nil
        ) {
            self.id = id
            self.passwordChanged = passwordChanged
            self.profile = profile
            self.links = links
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolValue: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var issuer: Okta.SAMLPayloadExecute.Data.Context.ProtocolValue.Issuer?

        public init(type: String? = nil, issuer: Okta.SAMLPayloadExecute.Data.Context.ProtocolValue.Issuer? = nil) {
            self.type = type
            self.issuer = issuer
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion.Subject.Confirmation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var recipient: String?

        public init(recipient: String? = nil) {
            self.recipient = recipient
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion.Subject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Confirmation: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var data: Okta.SAMLPayloadExecute.Data.Assertion.Subject.Confirmation.Data?

        public init(method: String? = nil, data: Okta.SAMLPayloadExecute.Data.Assertion.Subject.Confirmation.Data? = nil) {
            self.method = method
            self.data = data
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthnContext: Hashable, Sendable, JSON.Coded {
        @Named("authnContextClassRef")
        public var authnContextClassRef: String?

        public init(authnContextClassRef: String? = nil) {
            self.authnContextClassRef = authnContextClassRef
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion.Claims.AttributeValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        @Named("xsi:type")
        public var xsiType: String?

        public init(xsiType: String? = nil) {
            self.xsiType = xsiType
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion.Claims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        @Named("NameFormat")
        public var nameFormat: String?

        public init(nameFormat: String? = nil) {
            self.nameFormat = nameFormat
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion.Claims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeValues: Hashable, Sendable, JSON.Coded {
        public var attributes: Okta.SAMLPayloadExecute.Data.Assertion.Claims.AttributeValues.Attributes?
        public var value: String?

        public init(attributes: Okta.SAMLPayloadExecute.Data.Assertion.Claims.AttributeValues.Attributes? = nil, value: String? = nil) {
            self.attributes = attributes
            self.value = value
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subject: Hashable, Sendable, JSON.Coded {
        @Named("nameId")
        public var nameId: String?
        @Named("nameFormat")
        public var nameFormat: String?
        public var confirmation: Okta.SAMLPayloadExecute.Data.Assertion.Subject.Confirmation?

        public init(nameId: String? = nil, nameFormat: String? = nil, confirmation: Okta.SAMLPayloadExecute.Data.Assertion.Subject.Confirmation? = nil) {
            self.nameId = nameId
            self.nameFormat = nameFormat
            self.confirmation = confirmation
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        @Named("sessionIndex")
        public var sessionIndex: String?
        @Named("authnContext")
        public var authnContext: Okta.SAMLPayloadExecute.Data.Assertion.Authentication.AuthnContext?

        public init(sessionIndex: String? = nil, authnContext: Okta.SAMLPayloadExecute.Data.Assertion.Authentication.AuthnContext? = nil) {
            self.sessionIndex = sessionIndex
            self.authnContext = authnContext
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        @Named("audienceRestriction")
        public var audienceRestriction: [String]?

        public init(audienceRestriction: [String]? = nil) {
            self.audienceRestriction = audienceRestriction
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Claims: Hashable, Sendable, JSON.Coded {
        public var attributes: Okta.SAMLPayloadExecute.Data.Assertion.Claims.Attributes?
        @Named("attributeValues")
        public var attributeValues: [Okta.SAMLPayloadExecute.Data.Assertion.Claims.AttributeValues]?

        public init(attributes: Okta.SAMLPayloadExecute.Data.Assertion.Claims.Attributes? = nil, attributeValues: [Okta.SAMLPayloadExecute.Data.Assertion.Claims.AttributeValues]? = nil) {
            self.attributes = attributes
            self.attributeValues = attributeValues
        }
    }
}

extension Okta.SAMLPayloadExecute.Data.Assertion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lifetime: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?

        public init(expiration: Int64? = nil) {
            self.expiration = expiration
        }
    }
}

extension Okta.SAMLPayloadExecute.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var request: Okta.InlineHookRequestObject?
        public var session: Okta.SAMLPayloadExecute.Data.Context.Session?
        public var user: Okta.SAMLPayloadExecute.Data.Context.User?
        public var `protocol`: Okta.SAMLPayloadExecute.Data.Context.ProtocolValue?

        @inline(never)
        public init(
            request: Okta.InlineHookRequestObject? = nil,
            session: Okta.SAMLPayloadExecute.Data.Context.Session? = nil,
            user: Okta.SAMLPayloadExecute.Data.Context.User? = nil,
            protocol: Okta.SAMLPayloadExecute.Data.Context.ProtocolValue? = nil
        ) {
            self.request = request
            self.session = session
            self.user = user
            self.`protocol` = `protocol`
        }
    }
}

extension Okta.SAMLPayloadExecute.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assertion: Hashable, Sendable, JSON.Coded {
        public var subject: Okta.SAMLPayloadExecute.Data.Assertion.Subject?
        public var authentication: Okta.SAMLPayloadExecute.Data.Assertion.Authentication?
        public var conditions: Okta.SAMLPayloadExecute.Data.Assertion.Conditions?
        public var claims: [String: Okta.SAMLPayloadExecute.Data.Assertion.Claims]?
        public var lifetime: Okta.SAMLPayloadExecute.Data.Assertion.Lifetime?

        public init(
            subject: Okta.SAMLPayloadExecute.Data.Assertion.Subject? = nil,
            authentication: Okta.SAMLPayloadExecute.Data.Assertion.Authentication? = nil,
            conditions: Okta.SAMLPayloadExecute.Data.Assertion.Conditions? = nil,
            claims: [String: Okta.SAMLPayloadExecute.Data.Assertion.Claims]? = nil,
            lifetime: Okta.SAMLPayloadExecute.Data.Assertion.Lifetime? = nil
        ) {
            self.subject = subject
            self.authentication = authentication
            self.conditions = conditions
            self.claims = claims
            self.lifetime = lifetime
        }
    }
}

extension Okta.SAMLPayloadExecute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var context: Okta.SAMLPayloadExecute.Data.Context?
        public var assertion: Okta.SAMLPayloadExecute.Data.Assertion?

        @inline(never)
        public init(context: Okta.SAMLPayloadExecute.Data.Context? = nil, assertion: Okta.SAMLPayloadExecute.Data.Assertion? = nil) {
            self.context = context
            self.assertion = assertion
        }
    }
}
