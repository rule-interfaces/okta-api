public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicySettings: Hashable, Sendable, JSON.Coded {
        public var delegation: Okta.PasswordPolicyDelegationSettings?
        public var password: Okta.PasswordPolicyPasswordSettings?
        public var recovery: Okta.PasswordPolicyRecoverySettings?

        public init(delegation: Okta.PasswordPolicyDelegationSettings? = nil, password: Okta.PasswordPolicyPasswordSettings? = nil, recovery: Okta.PasswordPolicyRecoverySettings? = nil) {
            self.delegation = delegation
            self.password = password
            self.recovery = recovery
        }
    }
}
