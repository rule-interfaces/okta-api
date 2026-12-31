public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportScheduleSettings: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var timezone: String?

        public init(expression: String, timezone: String? = nil) {
            self.expression = expression
            self.timezone = timezone
        }
    }
}
