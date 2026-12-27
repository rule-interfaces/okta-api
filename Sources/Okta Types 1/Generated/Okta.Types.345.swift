public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyAuthenticationProviderCondition: Hashable, Sendable, JSON.Coded {
        public var include: [String]?
        public var provider: Okta.PasswordPolicyAuthenticationProviderCondition.Provider?

        public init(include: [String]? = nil, provider: Okta.PasswordPolicyAuthenticationProviderCondition.Provider? = nil) {
            self.include = include
            self.provider = provider
        }
    }
}

extension Okta.PasswordPolicyAuthenticationProviderCondition.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE_DIRECTORY": .activeDirectory
            case "ANY": .any
            case "LDAP": .ldap
            case "OKTA": .okta
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activeDirectory: "ACTIVE_DIRECTORY"
        case .any: "ANY"
        case .ldap: "LDAP"
        case .okta: "OKTA"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordPolicyAuthenticationProviderCondition {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activeDirectory
        case any
        case ldap
        case okta
        case other(String)
    }
}
