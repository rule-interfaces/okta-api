import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerJsonWebKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var e: String?
        public var kid: String?
        public var kty: String?
        public var n: String?
        public var status: String?
        public var use: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(alg: String? = nil, e: String? = nil, kid: String? = nil, kty: String? = nil, n: String? = nil, status: String? = nil, use: String? = nil, links: Okta.LinksSelf? = nil) {
            self.alg = alg
            self.e = e
            self.kid = kid
            self.kty = kty
            self.n = n
            self.status = status
            self.use = use
            self.links = links
        }
    }
}
