public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IDVEndpoints: Hashable, Sendable, JSON.Coded {
        public var authorization: Okta.IDVAuthorizationEndpoint
        public var jwks: Okta.OidcJwksEndpoint
        public var par: Okta.IDVParEndpoint
        public var token: Okta.IDVTokenEndpoint

        public init(authorization: Okta.IDVAuthorizationEndpoint, jwks: Okta.OidcJwksEndpoint, par: Okta.IDVParEndpoint, token: Okta.IDVTokenEndpoint) {
            self.authorization = authorization
            self.jwks = jwks
            self.par = par
            self.token = token
        }
    }
}
