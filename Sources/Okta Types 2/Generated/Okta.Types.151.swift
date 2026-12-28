import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenAuthorizationServerPolicyRuleAction: Hashable, Sendable, JSON.Coded {
        @Named("accessTokenLifetimeMinutes")
        public var accessTokenLifetimeMinutes: Int64?
        @Named("inlineHook")
        public var inlineHook: Okta.TokenAuthorizationServerPolicyRuleActionInlineHook?
        @Named("refreshTokenLifetimeMinutes")
        public var refreshTokenLifetimeMinutes: Int64?
        @Named("refreshTokenWindowMinutes")
        public var refreshTokenWindowMinutes: Int64?

        public init(
            accessTokenLifetimeMinutes: Int64? = nil,
            inlineHook: Okta.TokenAuthorizationServerPolicyRuleActionInlineHook? = nil,
            refreshTokenLifetimeMinutes: Int64? = nil,
            refreshTokenWindowMinutes: Int64? = nil
        ) {
            self.accessTokenLifetimeMinutes = accessTokenLifetimeMinutes
            self.inlineHook = inlineHook
            self.refreshTokenLifetimeMinutes = refreshTokenLifetimeMinutes
            self.refreshTokenWindowMinutes = refreshTokenWindowMinutes
        }
    }
}
