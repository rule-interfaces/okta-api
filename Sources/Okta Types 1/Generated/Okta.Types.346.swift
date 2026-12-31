public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyDelegationSettings: Hashable, Sendable, JSON.Coded {
        public var options: Okta.PasswordPolicyDelegationSettingsOptions?

        public init(options: Okta.PasswordPolicyDelegationSettingsOptions? = nil) {
            self.options = options
        }
    }
}
