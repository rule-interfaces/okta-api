import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthEndpoints: Hashable, Sendable, JSON.Coded {
        public var authorization: Okta.OAuthAuthorizationEndpoint?
        public var jwks: Okta.OidcJwksEndpoint?
        public var slo: Okta.OidcSloEndpoint?
        public var token: Okta.OAuthTokenEndpoint?
        @Named("userInfo")
        public var userInfo: Okta.OidcUserInfoEndpoint?

        public init(
            authorization: Okta.OAuthAuthorizationEndpoint? = nil,
            jwks: Okta.OidcJwksEndpoint? = nil,
            slo: Okta.OidcSloEndpoint? = nil,
            token: Okta.OAuthTokenEndpoint? = nil,
            userInfo: Okta.OidcUserInfoEndpoint? = nil
        ) {
            self.authorization = authorization
            self.jwks = jwks
            self.slo = slo
            self.token = token
            self.userInfo = userInfo
        }
    }
}
