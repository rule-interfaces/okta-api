public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogOutcome: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        public var result: Okta.LogOutcome.Result?

        public init(reason: String? = nil, result: Okta.LogOutcome.Result? = nil) {
            self.reason = reason
            self.result = result
        }
    }
}

extension Okta.LogOutcome.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "FAILURE": .failure
            case "SKIPPED": .skipped
            case "ALLOW": .allow
            case "DENY": .deny
            case "CHALLENGE": .challenge
            case "UNKNOWN": .unknown
            case "RATE_LIMIT": .rateLimit
            case "DEFERRED": .deferred
            case "SCHEDULED": .scheduled
            case "ABANDONED": .abandoned
            case "UNANSWERED": .unanswered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .failure: "FAILURE"
        case .skipped: "SKIPPED"
        case .allow: "ALLOW"
        case .deny: "DENY"
        case .challenge: "CHALLENGE"
        case .unknown: "UNKNOWN"
        case .rateLimit: "RATE_LIMIT"
        case .deferred: "DEFERRED"
        case .scheduled: "SCHEDULED"
        case .abandoned: "ABANDONED"
        case .unanswered: "UNANSWERED"
        case .other(let value): value
        }
    }
}

extension Okta.LogOutcome {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case skipped
        case allow
        case deny
        case challenge
        case unknown
        case rateLimit
        case deferred
        case scheduled
        case abandoned
        case unanswered
        case other(String)
    }
}
