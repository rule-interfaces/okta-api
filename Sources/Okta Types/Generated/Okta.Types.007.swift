import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ClientJsonWebKeyECResponse: Hashable, Sendable, JSON.Coded {
        public var kty: String?
        public var x: String?
        public var y: String?
        public var kid: String?
        public var status: Okta.OAuth2ClientJsonWebKeyECResponse.Status?
        public var created: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        @Named("_links")
        public var links: Okta.OAuthClientSecretLinks?

        public init(
            kty: String? = nil,
            x: String? = nil,
            y: String? = nil,
            kid: String? = nil,
            status: Okta.OAuth2ClientJsonWebKeyECResponse.Status? = nil,
            created: String? = nil,
            id: String? = nil,
            lastUpdated: String? = nil,
            links: Okta.OAuthClientSecretLinks? = nil
        ) {
            self.kty = kty
            self.x = x
            self.y = y
            self.kid = kid
            self.status = status
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.OAuth2ClientJsonWebKeyECResponse.Status {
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

extension Okta.OAuth2ClientJsonWebKeyECResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
