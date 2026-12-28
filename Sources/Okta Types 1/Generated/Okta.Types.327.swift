public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyRuleCustomCondition: Hashable, Sendable, JSON.Coded {
        public var condition: String

        public init(condition: String) {
            self.condition = condition
        }
    }
}
