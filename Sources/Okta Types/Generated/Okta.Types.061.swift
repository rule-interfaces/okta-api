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
    public struct InlineHookCreateResponse: Hashable, Sendable, JSON.Coded {
        public var channel: Okta.InlineHookChannel?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Okta.InlineHookCreateResponse.Status?
        public var type: Okta.InlineHookCreateResponse.TypeValue?
        public var version: String?
        @Named("_links")
        public var links: Okta.InlineHookLinksCreate?

        public init(
            channel: Okta.InlineHookChannel? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Okta.InlineHookCreateResponse.Status? = nil,
            type: Okta.InlineHookCreateResponse.TypeValue? = nil,
            version: String? = nil,
            links: Okta.InlineHookLinksCreate? = nil
        ) {
            self.channel = channel
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.type = type
            self.version = version
            self.links = links
        }
    }
}

extension Okta.InlineHookCreateResponse.Status {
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

extension Okta.InlineHookCreateResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.okta.import.transform": .comOktaImportTransform
            case "com.okta.oauth2.tokens.transform": .comOktaOauth2TokensTransform
            case "com.okta.saml.tokens.transform": .comOktaSamlTokensTransform
            case "com.okta.telephony.provider": .comOktaTelephonyProvider
            case "com.okta.user.credential.password.import": .comOktaUserCredentialPasswordImport
            case "com.okta.user.pre-registration": .comOktaUserPreRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comOktaImportTransform: "com.okta.import.transform"
        case .comOktaOauth2TokensTransform: "com.okta.oauth2.tokens.transform"
        case .comOktaSamlTokensTransform: "com.okta.saml.tokens.transform"
        case .comOktaTelephonyProvider: "com.okta.telephony.provider"
        case .comOktaUserCredentialPasswordImport: "com.okta.user.credential.password.import"
        case .comOktaUserPreRegistration: "com.okta.user.pre-registration"
        case .other(let value): value
        }
    }
}

extension Okta.InlineHookCreateResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.InlineHookCreateResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comOktaImportTransform
        case comOktaOauth2TokensTransform
        case comOktaSamlTokensTransform
        case comOktaTelephonyProvider
        case comOktaUserCredentialPasswordImport
        case comOktaUserPreRegistration
        case other(String)
    }
}
