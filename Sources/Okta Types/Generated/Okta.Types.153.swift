import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRuleActions: Hashable, Sendable, JSON.Coded {
        @Named("passwordChange")
        public var passwordChange: Okta.PasswordPolicyRuleAction?
        @Named("selfServicePasswordReset")
        public var selfServicePasswordReset: Okta.SelfServicePasswordResetAction?
        @Named("selfServiceUnlock")
        public var selfServiceUnlock: Okta.PasswordPolicyRuleAction?

        public init(
            passwordChange: Okta.PasswordPolicyRuleAction? = nil,
            selfServicePasswordReset: Okta.SelfServicePasswordResetAction? = nil,
            selfServiceUnlock: Okta.PasswordPolicyRuleAction? = nil
        ) {
            self.passwordChange = passwordChange
            self.selfServicePasswordReset = selfServicePasswordReset
            self.selfServiceUnlock = selfServiceUnlock
        }
    }
}
