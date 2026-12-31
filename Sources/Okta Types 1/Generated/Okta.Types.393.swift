import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyPasswordSettingsAge: Hashable, Sendable, JSON.Coded {
        @Named("expireWarnDays")
        public var expireWarnDays: Int64?
        @Named("historyCount")
        public var historyCount: Int64?
        @Named("maxAgeDays")
        public var maxAgeDays: Int64?
        @Named("minAgeMinutes")
        public var minAgeMinutes: Int64?

        public init(expireWarnDays: Int64? = nil, historyCount: Int64? = nil, maxAgeDays: Int64? = nil, minAgeMinutes: Int64? = nil) {
            self.expireWarnDays = expireWarnDays
            self.historyCount = historyCount
            self.maxAgeDays = maxAgeDays
            self.minAgeMinutes = minAgeMinutes
        }
    }
}
