import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoveryEmailProperties: Hashable, Sendable, JSON.Coded {
        @Named("recoveryToken")
        public var recoveryToken: Okta.PasswordPolicyRecoveryEmailRecoveryToken?

        public init(recoveryToken: Okta.PasswordPolicyRecoveryEmailRecoveryToken? = nil) {
            self.recoveryToken = recoveryToken
        }
    }
}
