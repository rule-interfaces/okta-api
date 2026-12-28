import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorPushTransactionWaitingNMC: Hashable, Sendable, JSON.Coded {
        @Named("factorResult")
        public var factorResult: Okta.UserFactorPushTransactionWaitingNMC.FactorResult?
        public var profile: Okta.UserFactorPushTransactionWaitingNMC.Profile?
        @Named("_embedded")
        public var embedded: Okta.NumberFactorChallengeEmbeddedLinks?
        @Named("_links")
        public var links: Okta.UserFactorPushTransactionWaitingNMC.Links?

        public init(
            factorResult: Okta.UserFactorPushTransactionWaitingNMC.FactorResult? = nil,
            profile: Okta.UserFactorPushTransactionWaitingNMC.Profile? = nil,
            embedded: Okta.NumberFactorChallengeEmbeddedLinks? = nil,
            links: Okta.UserFactorPushTransactionWaitingNMC.Links? = nil
        ) {
            self.factorResult = factorResult
            self.profile = profile
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.UserFactorPushTransactionWaitingNMC.FactorResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WAITING (with number matching challenge)": .waitingWithNumberMatchingChallenge
            case "WAITING": .waiting
            case "SUCCESS": .success
            case "REJECTED": .rejected
            case "TIMEOUT": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .waitingWithNumberMatchingChallenge: "WAITING (with number matching challenge)"
        case .waiting: "WAITING"
        case .success: "SUCCESS"
        case .rejected: "REJECTED"
        case .timeout: "TIMEOUT"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorPushTransactionWaitingNMC {
    public enum FactorResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waitingWithNumberMatchingChallenge
        case waiting
        case success
        case rejected
        case timeout
        case other(String)
    }
}

extension Okta.UserFactorPushTransactionWaitingNMC {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        @Named("credentialId")
        public var credentialId: String?

        public init(credentialId: String? = nil) {
            self.credentialId = credentialId
        }
    }
}

extension Okta.UserFactorPushTransactionWaitingNMC {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var poll: Okta.HrefObject?
        public var cancel: Okta.HrefObject?

        public init(poll: Okta.HrefObject? = nil, cancel: Okta.HrefObject? = nil) {
            self.poll = poll
            self.cancel = cancel
        }
    }
}
