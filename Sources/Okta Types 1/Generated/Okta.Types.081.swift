import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitWarningThresholdResponse: Hashable, Sendable, JSON.Coded {
        @Named("warningThreshold")
        public var warningThreshold: Int64?

        public init(warningThreshold: Int64? = nil) {
            self.warningThreshold = warningThreshold
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        @Named("assignUserToRealm")
        public var assignUserToRealm: Okta.AssignUserToRealm?

        public init(assignUserToRealm: Okta.AssignUserToRealm? = nil) {
            self.assignUserToRealm = assignUserToRealm
        }
    }
}
