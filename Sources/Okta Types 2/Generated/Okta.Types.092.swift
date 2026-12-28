public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolOAuth: Hashable, Sendable, JSON.Coded {
        public var credentials: Okta.OAuthCredentials?
        public var endpoints: Okta.OAuthEndpoints?
        public var scopes: [String]?
        public var type: String?

        public init(credentials: Okta.OAuthCredentials? = nil, endpoints: Okta.OAuthEndpoints? = nil, scopes: [String]? = nil, type: String? = nil) {
            self.credentials = credentials
            self.endpoints = endpoints
            self.scopes = scopes
            self.type = type
        }
    }
}
