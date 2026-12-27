import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolOidc: Hashable, Sendable, JSON.Coded {
        public var algorithms: Okta.OidcAlgorithms?
        public var credentials: Okta.OAuthCredentials?
        public var endpoints: Okta.OAuthEndpoints?
        public var issuer: Okta.OidcIssuer?
        @Named("oktaIdpOrgUrl")
        public var oktaIdpOrgUrl: String?
        public var scopes: [String]?
        public var settings: Okta.OidcSettings?
        public var type: String?

        public init(
            algorithms: Okta.OidcAlgorithms? = nil,
            credentials: Okta.OAuthCredentials? = nil,
            endpoints: Okta.OAuthEndpoints? = nil,
            issuer: Okta.OidcIssuer? = nil,
            oktaIdpOrgUrl: String? = nil,
            scopes: [String]? = nil,
            settings: Okta.OidcSettings? = nil,
            type: String? = nil
        ) {
            self.algorithms = algorithms
            self.credentials = credentials
            self.endpoints = endpoints
            self.issuer = issuer
            self.oktaIdpOrgUrl = oktaIdpOrgUrl
            self.scopes = scopes
            self.settings = settings
            self.type = type
        }
    }
}
