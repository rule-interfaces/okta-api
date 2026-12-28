public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProvider: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("issuerMode")
        public var issuerMode: Okta.IdentityProvider.IssuerMode?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var policy: Okta.IdentityProviderPolicy?
        public var properties: Okta.IdentityProviderProperties?
        public var `protocol`: Okta.IdentityProvider.ProtocolValue?
        public var status: Okta.IdentityProvider.Status?
        public var type: Okta.IdentityProvider.TypeValue?
        @Named("_links")
        public var links: Okta.IdentityProvider.Links?

        @inline(never)
        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuerMode: Okta.IdentityProvider.IssuerMode? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            policy: Okta.IdentityProviderPolicy? = nil,
            properties: Okta.IdentityProviderProperties? = nil,
            protocol: Okta.IdentityProvider.ProtocolValue? = nil,
            status: Okta.IdentityProvider.Status? = nil,
            type: Okta.IdentityProvider.TypeValue? = nil,
            links: Okta.IdentityProvider.Links? = nil
        ) {
            self.created = created
            self.id = id
            self.issuerMode = issuerMode
            self.lastUpdated = lastUpdated
            self.name = name
            self.policy = policy
            self.properties = properties
            self.`protocol` = `protocol`
            self.status = status
            self.type = type
            self.links = links
        }
    }
}

extension Okta.IdentityProvider.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM_URL": .customUrl
            case "DYNAMIC": .dynamic
            case "ORG_URL": .orgUrl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customUrl: "CUSTOM_URL"
        case .dynamic: "DYNAMIC"
        case .orgUrl: "ORG_URL"
        case .other(let value): value
        }
    }
}

extension Okta.IdentityProvider.ProtocolValue {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("SAML2") { return .protocolSaml(try Okta.ProtocolSaml.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OAUTH2") { return .protocolOAuth(try Okta.ProtocolOAuth.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OIDC") { return .protocolOidc(try Okta.ProtocolOidc.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MTLS") { return .protocolMtls(try Okta.ProtocolMtls.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ID_PROOFING") { return .protocolIdVerification(try Okta.ProtocolIdVerification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .protocolSaml(let value): try Okta.ProtocolSaml.coder.json(value)
                case .protocolOAuth(let value): try Okta.ProtocolOAuth.coder.json(value)
                case .protocolOidc(let value): try Okta.ProtocolOidc.coder.json(value)
                case .protocolMtls(let value): try Okta.ProtocolMtls.coder.json(value)
                case .protocolIdVerification(let value): try Okta.ProtocolIdVerification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.IdentityProvider.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.IdentityProvider.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "APPLE": .apple
            case "DISCORD": .discord
            case "FACEBOOK": .facebook
            case "GITHUB": .github
            case "GITLAB": .gitlab
            case "GOOGLE": .google
            case "IDV_CLEAR": .idvClear
            case "IDV_INCODE": .idvIncode
            case "IDV_PERSONA": .idvPersona
            case "IDV_STANDARD": .idvStandard
            case "LINKEDIN": .linkedin
            case "LOGINGOV": .logingov
            case "LOGINGOV_SANDBOX": .logingovSandbox
            case "MICROSOFT": .microsoft
            case "OIDC": .oidc
            case "OKTA_INTEGRATION": .oktaIntegration
            case "PAYPAL": .paypal
            case "PAYPAL_SANDBOX": .paypalSandbox
            case "SALESFORCE": .salesforce
            case "SAML2": .saml2
            case "SPOTIFY": .spotify
            case "X509": .x509
            case "XERO": .xero
            case "YAHOO": .yahoo
            case "YAHOOJP": .yahoojp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .apple: "APPLE"
        case .discord: "DISCORD"
        case .facebook: "FACEBOOK"
        case .github: "GITHUB"
        case .gitlab: "GITLAB"
        case .google: "GOOGLE"
        case .idvClear: "IDV_CLEAR"
        case .idvIncode: "IDV_INCODE"
        case .idvPersona: "IDV_PERSONA"
        case .idvStandard: "IDV_STANDARD"
        case .linkedin: "LINKEDIN"
        case .logingov: "LOGINGOV"
        case .logingovSandbox: "LOGINGOV_SANDBOX"
        case .microsoft: "MICROSOFT"
        case .oidc: "OIDC"
        case .oktaIntegration: "OKTA_INTEGRATION"
        case .paypal: "PAYPAL"
        case .paypalSandbox: "PAYPAL_SANDBOX"
        case .salesforce: "SALESFORCE"
        case .saml2: "SAML2"
        case .spotify: "SPOTIFY"
        case .x509: "X509"
        case .xero: "XERO"
        case .yahoo: "YAHOO"
        case .yahoojp: "YAHOOJP"
        case .other(let value): value
        }
    }
}

extension Okta.IdentityProvider {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customUrl
        case dynamic
        case orgUrl
        case other(String)
    }
}

extension Okta.IdentityProvider {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded {
        indirect case protocolSaml(Okta.ProtocolSaml)
        indirect case protocolOAuth(Okta.ProtocolOAuth)
        indirect case protocolOidc(Okta.ProtocolOidc)
        indirect case protocolMtls(Okta.ProtocolMtls)
        indirect case protocolIdVerification(Okta.ProtocolIdVerification)
        case other(JSON)
    }
}

extension Okta.IdentityProvider {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.IdentityProvider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case apple
        case discord
        case facebook
        case github
        case gitlab
        case google
        case idvClear
        case idvIncode
        case idvPersona
        case idvStandard
        case linkedin
        case logingov
        case logingovSandbox
        case microsoft
        case oidc
        case oktaIntegration
        case paypal
        case paypalSandbox
        case salesforce
        case saml2
        case spotify
        case x509
        case xero
        case yahoo
        case yahoojp
        case other(String)
    }
}

extension Okta.IdentityProvider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var acs: Okta.HrefObject?
        public var authorize: Okta.HrefObject?
        @Named("clientRedirectUri")
        public var clientRedirectUri: Okta.HrefObject?
        public var metadata: Okta.HrefObject?
        public var users: Okta.HrefObject?
        public var deactivate: Okta.HrefObject?
        public var activate: Okta.HrefObject?
        public var keys: Okta.HrefObject?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            self _self: Okta.HrefObjectSelfLink? = nil,
            acs: Okta.HrefObject? = nil,
            authorize: Okta.HrefObject? = nil,
            clientRedirectUri: Okta.HrefObject? = nil,
            metadata: Okta.HrefObject? = nil,
            users: Okta.HrefObject? = nil,
            deactivate: Okta.HrefObject? = nil,
            activate: Okta.HrefObject? = nil,
            keys: Okta.HrefObject? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.`self` = _self
            self.acs = acs
            self.authorize = authorize
            self.clientRedirectUri = clientRedirectUri
            self.metadata = metadata
            self.users = users
            self.deactivate = deactivate
            self.activate = activate
            self.keys = keys
            self.additional = additional
        }
    }
}
