import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ClientJsonEncryptionKeyResponse: Hashable, Sendable, JSON.Coded {
        public var e: String?
        public var kty: String?
        public var n: String?
        public var use: String?
        public var kid: String?
        public var status: Okta.OAuth2ClientJsonEncryptionKeyResponse.Status?
        public var created: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        @Named("_links")
        public var links: Okta.OAuthClientSecretLinks?

        public init(
            e: String? = nil,
            kty: String? = nil,
            n: String? = nil,
            use: String? = nil,
            kid: String? = nil,
            status: Okta.OAuth2ClientJsonEncryptionKeyResponse.Status? = nil,
            created: String? = nil,
            id: String? = nil,
            lastUpdated: String? = nil,
            links: Okta.OAuthClientSecretLinks? = nil
        ) {
            self.e = e
            self.kty = kty
            self.n = n
            self.use = use
            self.kid = kid
            self.status = status
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.OAuth2ClientJsonEncryptionKeyResponse.Status {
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

extension Okta.OAuth2ClientJsonEncryptionKeyResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
