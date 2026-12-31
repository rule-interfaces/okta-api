import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorPushTransactionTimeout: Hashable, Sendable, JSON.Coded {
        @Named("factorResult")
        public var factorResult: Okta.UserFactorPushTransactionTimeout.FactorResult?
        public var profile: Okta.UserFactorPushTransactionTimeout.Profile?
        @Named("_links")
        public var links: Okta.UserFactorPushTransactionTimeout.Links?

        public init(
            factorResult: Okta.UserFactorPushTransactionTimeout.FactorResult? = nil,
            profile: Okta.UserFactorPushTransactionTimeout.Profile? = nil,
            links: Okta.UserFactorPushTransactionTimeout.Links? = nil
        ) {
            self.factorResult = factorResult
            self.profile = profile
            self.links = links
        }
    }
}

extension Okta.UserFactorPushTransactionTimeout.FactorResult {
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

extension Okta.UserFactorPushTransactionTimeout {
    public enum FactorResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waitingWithNumberMatchingChallenge
        case waiting
        case success
        case rejected
        case timeout
        case other(String)
    }
}

extension Okta.UserFactorPushTransactionTimeout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        @Named("credentialId")
        public var credentialId: String?

        public init(credentialId: String? = nil) {
            self.credentialId = credentialId
        }
    }
}

extension Okta.UserFactorPushTransactionTimeout {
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
