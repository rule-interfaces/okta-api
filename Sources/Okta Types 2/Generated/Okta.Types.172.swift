public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookChannelHttpCreate: Hashable, Sendable, JSON.Coded {
        public var type: Okta.InlineHookChannelHttpCreate.TypeValue?
        public var version: String?
        public var config: Okta.InlineHookHttpConfigCreate?

        public init(type: Okta.InlineHookChannelHttpCreate.TypeValue? = nil, version: String? = nil, config: Okta.InlineHookHttpConfigCreate? = nil) {
            self.type = type
            self.version = version
            self.config = config
        }
    }
}

extension Okta.InlineHookChannelHttpCreate.TypeValue {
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

extension Okta.InlineHookChannelHttpCreate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case oauth
        case other(String)
    }
}
