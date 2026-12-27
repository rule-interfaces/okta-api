import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRuleGroupAssignment: Hashable, Sendable, JSON.Coded {
        @Named("groupIds")
        public var groupIds: [String]?

        public init(groupIds: [String]? = nil) {
            self.groupIds = groupIds
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRuleExpression: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: String?

        public init(type: String? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}
