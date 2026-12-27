import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecoveryQuestionCredential: Hashable, Sendable, JSON.Coded {
        public var answer: String?
        public var question: String?

        public init(answer: String? = nil, question: String? = nil) {
            self.answer = answer
            self.question = question
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForgotPasswordResponse: Hashable, Sendable, JSON.Coded {
        @Named("resetPasswordUrl")
        public var resetPasswordUrl: String?

        public init(resetPasswordUrl: String? = nil) {
            self.resetPasswordUrl = resetPasswordUrl
        }
    }
}
