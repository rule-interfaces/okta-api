public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionIdentityProvider: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Okta.SessionIdentityProvider.TypeValue?

        public init(id: String? = nil, type: Okta.SessionIdentityProvider.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Okta.SessionIdentityProvider.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE_DIRECTORY": .activeDirectory
            case "FEDERATION": .federation
            case "LDAP": .ldap
            case "OKTA": .okta
            case "SOCIAL": .social
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activeDirectory: "ACTIVE_DIRECTORY"
        case .federation: "FEDERATION"
        case .ldap: "LDAP"
        case .okta: "OKTA"
        case .social: "SOCIAL"
        case .other(let value): value
        }
    }
}

extension Okta.SessionIdentityProvider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activeDirectory
        case federation
        case ldap
        case okta
        case social
        case other(String)
    }
}
