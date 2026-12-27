import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyPasswordSettingsBreachedProtection: Hashable, Sendable, JSON.Coded {
        @Named("delegatedWorkflowId")
        public var delegatedWorkflowId: String?
        @Named("expireAfterDays")
        public var expireAfterDays: Int64?
        @Named("logoutEnabled")
        public var logoutEnabled: Bool?

        public init(delegatedWorkflowId: String? = nil, expireAfterDays: Int64? = nil, logoutEnabled: Bool? = nil) {
            self.delegatedWorkflowId = delegatedWorkflowId
            self.expireAfterDays = expireAfterDays
            self.logoutEnabled = logoutEnabled
        }
    }
}
