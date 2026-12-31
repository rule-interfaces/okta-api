public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlAcsEndpoint: Hashable, Sendable, JSON.Coded {
        public var binding: Okta.SamlAcsEndpoint.Binding?
        public var type: Okta.SamlAcsEndpoint.TypeValue?

        public init(binding: Okta.SamlAcsEndpoint.Binding? = nil, type: Okta.SamlAcsEndpoint.TypeValue? = nil) {
            self.binding = binding
            self.type = type
        }
    }
}

extension Okta.SamlAcsEndpoint.Binding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP-POST": .httpPost
            case "HTTP-REDIRECT": .httpRedirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpPost: "HTTP-POST"
        case .httpRedirect: "HTTP-REDIRECT"
        case .other(let value): value
        }
    }
}

extension Okta.SamlAcsEndpoint.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANCE": .instance
            case "ORG": .org
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instance: "INSTANCE"
        case .org: "ORG"
        case .other(let value): value
        }
    }
}

extension Okta.SamlAcsEndpoint {
    public enum Binding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpPost
        case httpRedirect
        case other(String)
    }
}

extension Okta.SamlAcsEndpoint {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case org
        case other(String)
    }
}
