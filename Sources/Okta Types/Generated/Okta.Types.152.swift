import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyRuleConditions: Hashable, Sendable, JSON.Coded {
        public var device: Okta.DeviceAccessPolicyRuleCondition?
        @Named("elCondition")
        public var elCondition: Okta.AccessPolicyRuleCustomCondition?
        public var network: Okta.PolicyNetworkCondition?
        public var people: Okta.PolicyPeopleCondition?
        public var platform: Okta.PlatformPolicyRuleCondition?
        @Named("riskScore")
        public var riskScore: Okta.RiskScorePolicyRuleCondition?
        @Named("userType")
        public var userType: Okta.UserTypeCondition?

        public init(
            device: Okta.DeviceAccessPolicyRuleCondition? = nil,
            elCondition: Okta.AccessPolicyRuleCustomCondition? = nil,
            network: Okta.PolicyNetworkCondition? = nil,
            people: Okta.PolicyPeopleCondition? = nil,
            platform: Okta.PlatformPolicyRuleCondition? = nil,
            riskScore: Okta.RiskScorePolicyRuleCondition? = nil,
            userType: Okta.UserTypeCondition? = nil
        ) {
            self.device = device
            self.elCondition = elCondition
            self.network = network
            self.people = people
            self.platform = platform
            self.riskScore = riskScore
            self.userType = userType
        }
    }
}
