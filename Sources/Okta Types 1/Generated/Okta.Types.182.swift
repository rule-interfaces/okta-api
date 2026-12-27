public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookChannelOAuthCreate: Hashable, Sendable, JSON.Coded {
        public var type: Okta.InlineHookChannelOAuthCreate.TypeValue?
        public var version: String?
        public var config: Okta.InlineHookOAuthChannelConfigCreate?

        public init(type: Okta.InlineHookChannelOAuthCreate.TypeValue? = nil, version: String? = nil, config: Okta.InlineHookOAuthChannelConfigCreate? = nil) {
            self.type = type
            self.version = version
            self.config = config
        }
    }
}

extension Okta.InlineHookChannelOAuthCreate.TypeValue {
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

extension Okta.InlineHookChannelOAuthCreate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case oauth
        case other(String)
    }
}
