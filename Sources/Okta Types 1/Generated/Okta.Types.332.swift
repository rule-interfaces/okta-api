public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRuleAction: Hashable, Sendable, JSON.Coded {
        public var access: Okta.PasswordPolicyRuleAction.Access?

        public init(access: Okta.PasswordPolicyRuleAction.Access? = nil) {
            self.access = access
        }
    }
}

extension Okta.PasswordPolicyRuleAction.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "DENY": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .deny: "DENY"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordPolicyRuleAction {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
