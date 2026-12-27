public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaSignOnPolicyRuleActions: Hashable, Sendable, JSON.Coded {
        public var signon: Okta.OktaSignOnPolicyRuleSignonActions?

        public init(signon: Okta.OktaSignOnPolicyRuleSignonActions? = nil) {
            self.signon = signon
        }
    }
}
