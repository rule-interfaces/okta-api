import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionAuthenticatorSettings: Hashable, Sendable, JSON.Coded {
        @Named("verifyKnowledgeSecondWhen2faRequired")
        public var verifyKnowledgeSecondWhen2faRequired: Bool?

        public init(verifyKnowledgeSecondWhen2faRequired: Bool? = nil) {
            self.verifyKnowledgeSecondWhen2faRequired = verifyKnowledgeSecondWhen2faRequired
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserLockoutSettings: Hashable, Sendable, JSON.Coded {
        @Named("preventBruteForceLockoutFromUnknownDevices")
        public var preventBruteForceLockoutFromUnknownDevices: Bool?

        public init(preventBruteForceLockoutFromUnknownDevices: Bool? = nil) {
            self.preventBruteForceLockoutFromUnknownDevices = preventBruteForceLockoutFromUnknownDevices
        }
    }
}
