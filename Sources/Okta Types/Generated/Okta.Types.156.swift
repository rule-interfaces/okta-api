public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceSignalCollectionPolicyRuleConditions: Hashable, Sendable, JSON.Coded {
        public var network: Okta.PolicyNetworkCondition?
        public var platform: Okta.DeviceSignalCollectionPlatformPolicyRuleCondition?

        public init(network: Okta.PolicyNetworkCondition? = nil, platform: Okta.DeviceSignalCollectionPlatformPolicyRuleCondition? = nil) {
            self.network = network
            self.platform = platform
        }
    }
}
