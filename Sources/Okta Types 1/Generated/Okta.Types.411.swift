public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoveryQuestionProperties: Hashable, Sendable, JSON.Coded {
        public var complexity: Okta.PasswordPolicyRecoveryQuestionComplexity?

        public init(complexity: Okta.PasswordPolicyRecoveryQuestionComplexity? = nil) {
            self.complexity = complexity
        }
    }
}
