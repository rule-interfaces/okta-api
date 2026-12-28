public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorEnrollmentPolicyRuleActionEnroll: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.AuthenticatorEnrollmentPolicyRuleActionEnroll.SelfValue?

        public init(self _self: Okta.AuthenticatorEnrollmentPolicyRuleActionEnroll.SelfValue? = nil) {
            self.`self` = _self
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyRuleActionEnroll.SelfValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHALLENGE": .challenge
            case "LOGIN": .login
            case "NEVER": .never
            case "NEVER_INCLUDING_RECOVERY": .neverIncludingRecovery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "CHALLENGE"
        case .login: "LOGIN"
        case .never: "NEVER"
        case .neverIncludingRecovery: "NEVER_INCLUDING_RECOVERY"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyRuleActionEnroll {
    public enum SelfValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case login
        case never
        case neverIncludingRecovery
        case other(String)
    }
}
