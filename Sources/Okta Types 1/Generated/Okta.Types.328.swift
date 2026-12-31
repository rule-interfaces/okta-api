public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAccessPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var assurance: Okta.DevicePolicyRuleConditionAssurance?
        public var managed: Bool?
        public var registered: Bool?

        public init(assurance: Okta.DevicePolicyRuleConditionAssurance? = nil, managed: Bool? = nil, registered: Bool? = nil) {
            self.assurance = assurance
            self.managed = managed
            self.registered = registered
        }
    }
}
