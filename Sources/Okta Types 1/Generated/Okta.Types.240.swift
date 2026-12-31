public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationProviderWritable: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Okta.AuthenticationProviderWritable.TypeValue?

        public init(name: String? = nil, type: Okta.AuthenticationProviderWritable.TypeValue? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension Okta.AuthenticationProviderWritable.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE_DIRECTORY": .activeDirectory
            case "FEDERATION": .federation
            case "IMPORT": .`import`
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
        case .`import`: "IMPORT"
        case .ldap: "LDAP"
        case .okta: "OKTA"
        case .social: "SOCIAL"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticationProviderWritable {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activeDirectory
        case federation
        case `import`
        case ldap
        case okta
        case social
        case other(String)
    }
}
