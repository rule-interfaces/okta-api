public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthAuthorizationEndpoint: Hashable, Sendable, JSON.Coded {
        public var binding: Okta.OAuthAuthorizationEndpoint.Binding?
        public var url: String?

        public init(binding: Okta.OAuthAuthorizationEndpoint.Binding? = nil, url: String? = nil) {
            self.binding = binding
            self.url = url
        }
    }
}

extension Okta.OAuthAuthorizationEndpoint.Binding {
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

extension Okta.OAuthAuthorizationEndpoint {
    public enum Binding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpPost
        case httpRedirect
        case other(String)
    }
}
