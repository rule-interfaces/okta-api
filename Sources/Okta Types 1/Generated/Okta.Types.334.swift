import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyRuleAuthContextCondition: Hashable, Sendable, JSON.Coded {
        @Named("authType")
        public var authType: Okta.PolicyRuleAuthContextCondition.AuthType?

        public init(authType: Okta.PolicyRuleAuthContextCondition.AuthType? = nil) {
            self.authType = authType
        }
    }
}

extension Okta.PolicyRuleAuthContextCondition.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "LDAP_INTERFACE": .ldapInterface
            case "RADIUS": .radius
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .ldapInterface: "LDAP_INTERFACE"
        case .radius: "RADIUS"
        case .other(let value): value
        }
    }
}

extension Okta.PolicyRuleAuthContextCondition {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case ldapInterface
        case radius
        case other(String)
    }
}
