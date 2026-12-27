public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRuleGroupCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [String]?

        public init(exclude: [String]? = nil) {
            self.exclude = exclude
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRuleUserCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [String]?

        public init(exclude: [String]? = nil) {
            self.exclude = exclude
        }
    }
}
