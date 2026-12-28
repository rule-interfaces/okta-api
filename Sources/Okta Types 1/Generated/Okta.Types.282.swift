public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventHookFilterMapObject: Hashable, Sendable, JSON.Coded {
        public var condition: Okta.EventHookFilterMapObjectCondition?
        public var event: String?

        public init(condition: Okta.EventHookFilterMapObjectCondition? = nil, event: String? = nil) {
            self.condition = condition
            self.event = event
        }
    }
}
