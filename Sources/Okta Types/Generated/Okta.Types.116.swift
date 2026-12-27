import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorPushTransactionRejected: Hashable, Sendable, JSON.Coded {
        @Named("factorResult")
        public var factorResult: Okta.UserFactorPushTransactionRejected.FactorResult?
        public var profile: Okta.UserFactorPushTransactionRejected.Profile?
        @Named("_links")
        public var links: Okta.UserFactorPushTransactionRejected.Links?

        public init(
            factorResult: Okta.UserFactorPushTransactionRejected.FactorResult? = nil,
            profile: Okta.UserFactorPushTransactionRejected.Profile? = nil,
            links: Okta.UserFactorPushTransactionRejected.Links? = nil
        ) {
            self.factorResult = factorResult
            self.profile = profile
            self.links = links
        }
    }
}

extension Okta.UserFactorPushTransactionRejected.FactorResult {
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

extension Okta.UserFactorPushTransactionRejected {
    public enum FactorResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waitingWithNumberMatchingChallenge
        case waiting
        case success
        case rejected
        case timeout
        case other(String)
    }
}

extension Okta.UserFactorPushTransactionRejected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        @Named("credentialId")
        public var credentialId: String?

        public init(credentialId: String? = nil) {
            self.credentialId = credentialId
        }
    }
}

extension Okta.UserFactorPushTransactionRejected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var verify: Okta.HrefObject?
        public var factor: Okta.UserFactor?

        public init(verify: Okta.HrefObject? = nil, factor: Okta.UserFactor? = nil) {
            self.verify = verify
            self.factor = factor
        }
    }
}
