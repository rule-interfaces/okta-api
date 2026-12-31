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
    public struct UserFactorVerifyResponse: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("factorMessage")
        public var factorMessage: String?
        @Named("factorResult")
        public var factorResult: Okta.UserFactorVerifyResponse.FactorResult?
        public var profile: [String: JSON]?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.UserFactorLinks?

        @inline(never)
        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            factorMessage: String? = nil,
            factorResult: Okta.UserFactorVerifyResponse.FactorResult? = nil,
            profile: [String: JSON]? = nil,
            embedded: [String: JSON]? = nil,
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

extension Okta.UserFactorVerifyResponse.FactorResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHALLENGE": .challenge
            case "ERROR": .error
            case "EXPIRED": .expired
            case "FAILED": .failed
            case "PASSCODE_REPLAYED": .passcodeReplayed
            case "REJECTED": .rejected
            case "SUCCESS": .success
            case "TIMEOUT": .timeout
            case "TIME_WINDOW_EXCEEDED": .timeWindowExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "CHALLENGE"
        case .error: "ERROR"
        case .expired: "EXPIRED"
        case .failed: "FAILED"
        case .passcodeReplayed: "PASSCODE_REPLAYED"
        case .rejected: "REJECTED"
        case .success: "SUCCESS"
        case .timeout: "TIMEOUT"
        case .timeWindowExceeded: "TIME_WINDOW_EXCEEDED"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorVerifyResponse {
    public enum FactorResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case error
        case expired
        case failed
        case passcodeReplayed
        case rejected
        case success
        case timeout
        case timeWindowExceeded
        case other(String)
    }
}
