public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthCredentialsClient: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var pkceRequired: Bool?
        public var tokenEndpointAuthMethod: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, pkceRequired: Bool? = nil, tokenEndpointAuthMethod: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.pkceRequired = pkceRequired
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        }
    }
}
