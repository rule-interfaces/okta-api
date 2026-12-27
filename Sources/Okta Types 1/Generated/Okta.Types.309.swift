public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookChannelOAuth: Hashable, Sendable, JSON.Coded {
        public var type: Okta.InlineHookChannelOAuth.TypeValue?
        public var version: String?
        public var config: Okta.InlineHookOAuthChannelConfig?

        public init(type: Okta.InlineHookChannelOAuth.TypeValue? = nil, version: String? = nil, config: Okta.InlineHookOAuthChannelConfig? = nil) {
            self.type = type
            self.version = version
            self.config = config
        }
    }
}

extension Okta.InlineHookChannelOAuth.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP": .http
            case "OAUTH": .oauth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "HTTP"
        case .oauth: "OAUTH"
        case .other(let value): value
        }
    }
}

extension Okta.InlineHookChannelOAuth {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case oauth
        case other(String)
    }
}
