public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoveryFactors: Hashable, Sendable, JSON.Coded {
        public var oktaCall: Okta.PasswordPolicyRecoveryFactorSettings?
        public var oktaEmail: Okta.PasswordPolicyRecoveryEmail?
        public var oktaSms: Okta.PasswordPolicyRecoveryFactorSettings?
        public var recoveryQuestion: Okta.PasswordPolicyRecoveryQuestion?

        public init(
            oktaCall: Okta.PasswordPolicyRecoveryFactorSettings? = nil,
            oktaEmail: Okta.PasswordPolicyRecoveryEmail? = nil,
            oktaSms: Okta.PasswordPolicyRecoveryFactorSettings? = nil,
            recoveryQuestion: Okta.PasswordPolicyRecoveryQuestion? = nil
        ) {
            self.oktaCall = oktaCall
            self.oktaEmail = oktaEmail
            self.oktaSms = oktaSms
            self.recoveryQuestion = recoveryQuestion
        }
    }
}
