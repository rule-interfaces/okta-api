public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceSignalCollectionPlatformPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform]?
        public var include: [Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform]?

        public init(exclude: [Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform]? = nil, include: [Okta.DeviceSignalCollectionPlatformConditionEvaluatorPlatform]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}
