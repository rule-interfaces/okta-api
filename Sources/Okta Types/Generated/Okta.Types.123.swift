public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorVerifyResponseWaiting: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("factorMessage")
        public var factorMessage: String?
        @Named("factorResult")
        public var factorResult: String?
        public var profile: [String: JSON]?
        @Named("_embedded")
        public var embedded: Okta.UserFactorVerifyResponseWaiting.Embedded?
        @Named("_links")
        public var links: Okta.UserFactorLinks?

        @inline(never)
        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            factorMessage: String? = nil,
            factorResult: String? = nil,
            profile: [String: JSON]? = nil,
            embedded: Okta.UserFactorVerifyResponseWaiting.Embedded? = nil,
            links: Okta.UserFactorLinks? = nil
        ) {
            self.expiresAt = expiresAt
            self.factorMessage = factorMessage
            self.factorResult = factorResult
            self.profile = profile
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.UserFactorVerifyResponseWaiting.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Challenge: Hashable, Sendable, JSON.Coded {
        @Named("correctAnswer")
        public var correctAnswer: Int64?

        public init(correctAnswer: Int64? = nil) {
            self.correctAnswer = correctAnswer
        }
    }
}

extension Okta.UserFactorVerifyResponseWaiting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var challenge: Okta.UserFactorVerifyResponseWaiting.Embedded.Challenge?
        @Rest
        public var additional: [String: JSON]

        public init(challenge: Okta.UserFactorVerifyResponseWaiting.Embedded.Challenge? = nil, additional: [String: JSON] = [:]) {
            self.challenge = challenge
            self.additional = additional
        }
    }
}
