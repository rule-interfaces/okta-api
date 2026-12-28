public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventHookFilterMapObjectCondition: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var version: String?

        public init(expression: String? = nil, version: String? = nil) {
            self.expression = expression
            self.version = version
        }
    }
}
