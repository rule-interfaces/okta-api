import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminConsoleSettings: Hashable, Sendable, JSON.Coded {
        @Named("sessionIdleTimeoutMinutes")
        public var sessionIdleTimeoutMinutes: Int64?
        @Named("sessionMaxLifetimeMinutes")
        public var sessionMaxLifetimeMinutes: Int64?

        public init(sessionIdleTimeoutMinutes: Int64? = nil, sessionMaxLifetimeMinutes: Int64? = nil) {
            self.sessionIdleTimeoutMinutes = sessionIdleTimeoutMinutes
            self.sessionMaxLifetimeMinutes = sessionMaxLifetimeMinutes
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRuleAction: Hashable, Sendable, JSON.Coded {
        @Named("assignUserToGroups")
        public var assignUserToGroups: Okta.GroupRuleGroupAssignment?

        public init(assignUserToGroups: Okta.GroupRuleGroupAssignment? = nil) {
            self.assignUserToGroups = assignUserToGroups
        }
    }
}
