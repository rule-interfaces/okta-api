public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoverySettings: Hashable, Sendable, JSON.Coded {
        public var factors: Okta.PasswordPolicyRecoveryFactors?

        public init(factors: Okta.PasswordPolicyRecoveryFactors? = nil) {
            self.factors = factors
        }
    }
}
