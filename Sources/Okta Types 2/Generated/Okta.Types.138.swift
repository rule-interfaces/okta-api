import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningConnectionOauthRequestProfile: Hashable, Sendable, JSON.Coded {
        @Named("authScheme")
        public let authScheme: Okta.ProvisioningConnectionOauthRequestProfile.AuthScheme
        @Named("clientId")
        public var clientId: String?
        public var settings: Okta.Office365ProvisioningSettings?
        public var signing: Okta.Org2OrgProvisioningOAuthSigningSettings?

        public init(clientId: String? = nil, settings: Okta.Office365ProvisioningSettings? = nil, signing: Okta.Org2OrgProvisioningOAuthSigningSettings? = nil) {
            self.clientId = clientId
            self.settings = settings
            self.signing = signing
            self.authScheme = .oauth2
        }

        private init(
            authScheme: Okta.ProvisioningConnectionOauthRequestProfile.AuthScheme,
            clientId: String?,
            settings: Okta.Office365ProvisioningSettings?,
            signing: Okta.Org2OrgProvisioningOAuthSigningSettings?
        ) {
            self.authScheme = authScheme
            self.clientId = clientId
            self.settings = settings
            self.signing = signing
        }
    }
}

extension Okta.ProvisioningConnectionOauthRequestProfile.AuthScheme {
    public var description: String { rawValue }
}

extension Okta.ProvisioningConnectionOauthRequestProfile {
    public enum AuthScheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2 = "OAUTH2"
    }
}
