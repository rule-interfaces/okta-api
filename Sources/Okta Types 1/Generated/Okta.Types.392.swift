import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyDelegationSettingsOptions: Hashable, Sendable, JSON.Coded {
        @Named("skipUnlock")
        public var skipUnlock: Bool?

        public init(skipUnlock: Bool? = nil) {
            self.skipUnlock = skipUnlock
        }
    }
}
