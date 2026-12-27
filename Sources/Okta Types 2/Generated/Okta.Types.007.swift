import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppConnectionUserProvisionJWKResponse: Hashable, Sendable, JSON.Coded {
        public var jwks: Okta.AppConnectionUserProvisionJWKList

        public init(jwks: Okta.AppConnectionUserProvisionJWKList) {
            self.jwks = jwks
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningConnectionTokenRequest: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.ProvisioningConnectionTokenRequestProfile
        @Named("baseUrl")
        public var baseUrl: String?

        public init(profile: Okta.ProvisioningConnectionTokenRequestProfile, baseUrl: String? = nil) {
            self.profile = profile
            self.baseUrl = baseUrl
        }
    }
}
