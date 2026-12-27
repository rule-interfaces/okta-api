import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ClientSecret: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String?
        public var created: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var secretHash: String?
        public var status: Okta.OAuth2ClientSecret.Status?
        @Named("_links")
        public var links: Okta.OAuthClientSecretLinks?

        public init(
            clientSecret: String? = nil,
            created: String? = nil,
            id: String? = nil,
            lastUpdated: String? = nil,
            secretHash: String? = nil,
            status: Okta.OAuth2ClientSecret.Status? = nil,
            links: Okta.OAuthClientSecretLinks? = nil
        ) {
            self.clientSecret = clientSecret
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.secretHash = secretHash
            self.status = status
            self.links = links
        }
    }
}

extension Okta.OAuth2ClientSecret.Status {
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

extension Okta.OAuth2ClientSecret {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
