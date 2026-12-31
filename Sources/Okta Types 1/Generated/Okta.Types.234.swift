import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberFactorChallengeEmbeddedLinks: Hashable, Sendable, JSON.Coded {
        public var challenge: Okta.NumberFactorChallengeEmbeddedLinks.Challenge?

        public init(challenge: Okta.NumberFactorChallengeEmbeddedLinks.Challenge? = nil) {
            self.challenge = challenge
        }
    }
}

extension Okta.NumberFactorChallengeEmbeddedLinks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Challenge: Hashable, Sendable, JSON.Coded {
        @Named("correctAnswer")
        public var correctAnswer: Int64?

        public init(correctAnswer: Int64? = nil) {
            self.correctAnswer = correctAnswer
        }
    }
}
