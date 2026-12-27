import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdpDiscoveryPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var app: Okta.AppAndInstancePolicyRuleCondition?
        public var network: Okta.PolicyNetworkCondition?
        public var platform: Okta.IdpDiscoveryPlatformPolicyRuleCondition?
        @Named("userIdentifier")
        public var userIdentifier: Okta.UserIdentifierPolicyRuleCondition?

        public init(
            app: Okta.AppAndInstancePolicyRuleCondition? = nil,
            network: Okta.PolicyNetworkCondition? = nil,
            platform: Okta.IdpDiscoveryPlatformPolicyRuleCondition? = nil,
            userIdentifier: Okta.UserIdentifierPolicyRuleCondition? = nil
        ) {
            self.app = app
            self.network = network
            self.platform = platform
            self.userIdentifier = userIdentifier
        }
    }
}
