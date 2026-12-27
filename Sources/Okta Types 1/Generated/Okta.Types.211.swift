public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientUpdatePolicyRuleActionsObject: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var value: Okta.ClientUpdatePolicyRuleActionsObject.Value?

        public init(action: String? = nil, value: Okta.ClientUpdatePolicyRuleActionsObject.Value? = nil) {
            self.action = action
            self.value = value
        }
    }
}

extension Okta.ClientUpdatePolicyRuleActionsObject.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "HOTFIX_ONLY": .hotfixOnly
            case "DENY": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .hotfixOnly: "HOTFIX_ONLY"
        case .deny: "DENY"
        case .other(let value): value
        }
    }
}

extension Okta.ClientUpdatePolicyRuleActionsObject {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case hotfixOnly
        case deny
        case other(String)
    }
}
