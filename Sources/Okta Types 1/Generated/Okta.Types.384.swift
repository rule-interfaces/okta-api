import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileEnrollmentPolicyRuleActivationRequirement: Hashable, Sendable, JSON.Coded {
        @Named("emailVerification")
        public var emailVerification: Bool?

        public init(emailVerification: Bool? = nil) {
            self.emailVerification = emailVerification
        }
    }
}
