import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoveryQuestionComplexity: Hashable, Sendable, JSON.Coded {
        @Named("minLength")
        public var minLength: Int64?

        public init(minLength: Int64? = nil) {
            self.minLength = minLength
        }
    }
}
