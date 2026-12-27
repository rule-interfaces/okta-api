import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ResourceServerJsonWebKey: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var e: String?
        public var id: String?
        public var kid: String?
        public var kty: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var n: String?
        public var status: Okta.OAuth2ResourceServerJsonWebKey.Status?
        public var use: String?
        @Named("_links")
        public var links: Okta.OAuthResourceServerKeyLinks?

        public init(
            created: String? = nil,
            e: String? = nil,
            id: String? = nil,
            kid: String? = nil,
            kty: String? = nil,
            lastUpdated: String? = nil,
            n: String? = nil,
            status: Okta.OAuth2ResourceServerJsonWebKey.Status? = nil,
            use: String? = nil,
            links: Okta.OAuthResourceServerKeyLinks? = nil
        ) {
            self.created = created
            self.e = e
            self.id = id
            self.kid = kid
            self.kty = kty
            self.lastUpdated = lastUpdated
            self.n = n
            self.status = status
            self.use = use
            self.links = links
        }
    }
}

extension Okta.OAuth2ResourceServerJsonWebKey.Status {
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

extension Okta.OAuth2ResourceServerJsonWebKey {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
