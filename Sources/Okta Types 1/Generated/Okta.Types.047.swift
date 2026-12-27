public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaUserGroupProfile: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var e: String?
        public var kid: String?
        public var kty: String?
        public var n: String?
        public var use: String?

        public init(alg: String? = nil, e: String? = nil, kid: String? = nil, kty: String? = nil, n: String? = nil, use: String? = nil) {
            self.alg = alg
            self.e = e
            self.kid = kid
            self.kty = kty
            self.n = n
            self.use = use
        }
    }
}
