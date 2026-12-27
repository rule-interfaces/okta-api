import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyRuleActions: Hashable, Sendable, JSON.Coded {
        @Named("appSignOn")
        public var appSignOn: Okta.AccessPolicyRuleApplicationSignOn?

        public init(appSignOn: Okta.AccessPolicyRuleApplicationSignOn? = nil) {
            self.appSignOn = appSignOn
        }
    }
}
