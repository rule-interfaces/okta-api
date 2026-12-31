public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorEnrollmentPolicyRuleActions: Hashable, Sendable, JSON.Coded {
        public var enroll: Okta.AuthenticatorEnrollmentPolicyRuleActionEnroll?

        public init(enroll: Okta.AuthenticatorEnrollmentPolicyRuleActionEnroll? = nil) {
            self.enroll = enroll
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionViolationDetectionPolicyEvaluation: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
