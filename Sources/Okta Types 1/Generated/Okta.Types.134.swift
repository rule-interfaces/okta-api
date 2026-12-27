public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerJsonWebKey: Hashable, Sendable, JSON.Coded {
        public var e: String?
        public var kid: String?
        public var kty: String?
        public var n: String?
        public var status: Okta.ResourceServerJsonWebKey.Status?
        public var use: String?

        public init(e: String? = nil, kid: String? = nil, kty: String? = nil, n: String? = nil, status: Okta.ResourceServerJsonWebKey.Status? = nil, use: String? = nil) {
            self.e = e
            self.kid = kid
            self.kty = kty
            self.n = n
            self.status = status
            self.use = use
        }
    }
}

extension Okta.ResourceServerJsonWebKey.Status {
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

extension Okta.ResourceServerJsonWebKey {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
