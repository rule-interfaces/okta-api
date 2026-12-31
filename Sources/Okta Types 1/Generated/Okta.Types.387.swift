import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaSignOnPolicyRuleSignonSessionActions: Hashable, Sendable, JSON.Coded {
        @Named("maxSessionIdleMinutes")
        public var maxSessionIdleMinutes: Int64?
        @Named("maxSessionLifetimeMinutes")
        public var maxSessionLifetimeMinutes: Int64?
        @Named("usePersistentCookie")
        public var usePersistentCookie: Bool?

        public init(maxSessionIdleMinutes: Int64? = nil, maxSessionLifetimeMinutes: Int64? = nil, usePersistentCookie: Bool? = nil) {
            self.maxSessionIdleMinutes = maxSessionIdleMinutes
            self.maxSessionLifetimeMinutes = maxSessionLifetimeMinutes
            self.usePersistentCookie = usePersistentCookie
        }
    }
}
