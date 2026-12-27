import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyPasswordSettings: Hashable, Sendable, JSON.Coded {
        public var age: Okta.PasswordPolicyPasswordSettingsAge?
        public var complexity: Okta.PasswordPolicyPasswordSettingsComplexity?
        public var lockout: Okta.PasswordPolicyPasswordSettingsLockout?
        @Named("breachedProtection")
        public var breachedProtection: Okta.PasswordPolicyPasswordSettingsBreachedProtection?

        public init(
            age: Okta.PasswordPolicyPasswordSettingsAge? = nil,
            complexity: Okta.PasswordPolicyPasswordSettingsComplexity? = nil,
            lockout: Okta.PasswordPolicyPasswordSettingsLockout? = nil,
            breachedProtection: Okta.PasswordPolicyPasswordSettingsBreachedProtection? = nil
        ) {
            self.age = age
            self.complexity = complexity
            self.lockout = lockout
            self.breachedProtection = breachedProtection
        }
    }
}
