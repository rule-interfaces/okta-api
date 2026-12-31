import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthApplicationCredentials: Hashable, Sendable, JSON.Coded {
        public var signing: Okta.ApplicationCredentialsSigning?
        @Named("userNameTemplate")
        public var userNameTemplate: Okta.ApplicationCredentialsUsernameTemplate?
        @Named("oauthClient")
        public var oauthClient: Okta.ApplicationCredentialsOAuthClient?

        public init(
            signing: Okta.ApplicationCredentialsSigning? = nil,
            userNameTemplate: Okta.ApplicationCredentialsUsernameTemplate? = nil,
            oauthClient: Okta.ApplicationCredentialsOAuthClient? = nil
        ) {
            self.signing = signing
            self.userNameTemplate = userNameTemplate
            self.oauthClient = oauthClient
        }
    }
}
