import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorPushTransaction: Hashable, Sendable, JSON.Coded {
        @Named("factorResult")
        public var factorResult: Okta.UserFactorPushTransaction.FactorResult?

        public init(factorResult: Okta.UserFactorPushTransaction.FactorResult? = nil) {
            self.factorResult = factorResult
        }
    }
}

extension Okta.UserFactorPushTransaction.FactorResult {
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

extension Okta.UserFactorPushTransaction {
    public enum FactorResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waitingWithNumberMatchingChallenge
        case waiting
        case success
        case rejected
        case timeout
        case other(String)
    }
}
