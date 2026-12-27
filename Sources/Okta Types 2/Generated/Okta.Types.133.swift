public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCredentialsWritable: Hashable, Sendable, JSON.Coded {
        public var password: Okta.PasswordCredential?
        public var provider: Okta.AuthenticationProviderWritable?
        public var recoveryQuestion: Okta.RecoveryQuestionCredential?

        public init(password: Okta.PasswordCredential? = nil, provider: Okta.AuthenticationProviderWritable? = nil, recoveryQuestion: Okta.RecoveryQuestionCredential? = nil) {
            self.password = password
            self.provider = provider
            self.recoveryQuestion = recoveryQuestion
        }
    }
}
