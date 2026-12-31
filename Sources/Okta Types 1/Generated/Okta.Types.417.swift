import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoveryEmailRecoveryToken: Hashable, Sendable, JSON.Coded {
        @Named("tokenLifetimeMinutes")
        public var tokenLifetimeMinutes: Int64?

        public init(tokenLifetimeMinutes: Int64? = nil) {
            self.tokenLifetimeMinutes = tokenLifetimeMinutes
        }
    }
}
