import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationCredentials: Hashable, Sendable, JSON.Coded {
        public var signing: Okta.ApplicationCredentialsSigning?
        @Named("userNameTemplate")
        public var userNameTemplate: Okta.ApplicationCredentialsUsernameTemplate?

        public init(signing: Okta.ApplicationCredentialsSigning? = nil, userNameTemplate: Okta.ApplicationCredentialsUsernameTemplate? = nil) {
            self.signing = signing
            self.userNameTemplate = userNameTemplate
        }
    }
}
