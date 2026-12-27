import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BehaviorRuleSettingsAnomalousDevice: Hashable, Sendable, JSON.Coded {
        @Named("maxEventsUsedForEvaluation")
        public var maxEventsUsedForEvaluation: Int64?
        @Named("minEventsNeededForEvaluation")
        public var minEventsNeededForEvaluation: Int64?

        public init(maxEventsUsedForEvaluation: Int64? = nil, minEventsNeededForEvaluation: Int64? = nil) {
            self.maxEventsUsedForEvaluation = maxEventsUsedForEvaluation
            self.minEventsNeededForEvaluation = minEventsNeededForEvaluation
        }
    }
}
