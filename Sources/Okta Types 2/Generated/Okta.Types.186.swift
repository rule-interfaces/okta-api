import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileEnrollmentPolicyRuleActions: Hashable, Sendable, JSON.Coded {
        @Named("profileEnrollment")
        public var profileEnrollment: Okta.ProfileEnrollmentPolicyRuleAction?

        public init(profileEnrollment: Okta.ProfileEnrollmentPolicyRuleAction? = nil) {
            self.profileEnrollment = profileEnrollment
        }
    }
}
