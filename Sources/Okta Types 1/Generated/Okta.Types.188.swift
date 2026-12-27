public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseToken: Hashable, Sendable, JSON.Coded {
        public var claims: JSON?
        public var token: Okta.BaseToken.Token?

        public init(claims: JSON? = nil, token: Okta.BaseToken.Token? = nil) {
            self.claims = claims
            self.token = token
        }
    }
}

extension Okta.BaseToken.Token {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lifetime: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?

        public init(expiration: Int64? = nil) {
            self.expiration = expiration
        }
    }
}

extension Okta.BaseToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var lifetime: Okta.BaseToken.Token.Lifetime?

        public init(lifetime: Okta.BaseToken.Token.Lifetime? = nil) {
            self.lifetime = lifetime
        }
    }
}
