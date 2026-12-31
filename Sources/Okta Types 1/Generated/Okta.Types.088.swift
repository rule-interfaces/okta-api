import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedOriginScope: Hashable, Sendable, JSON.Coded {
        @Named("allowedOktaApps")
        public var allowedOktaApps: [String]?
        public var type: Okta.TrustedOriginScope.TypeValue?

        public init(allowedOktaApps: [String]? = nil, type: Okta.TrustedOriginScope.TypeValue? = nil) {
            self.allowedOktaApps = allowedOktaApps
            self.type = type
        }
    }
}

extension Okta.TrustedOriginScope.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CORS": .cors
            case "IFRAME_EMBED": .iframeEmbed
            case "REDIRECT": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cors: "CORS"
        case .iframeEmbed: "IFRAME_EMBED"
        case .redirect: "REDIRECT"
        case .other(let value): value
        }
    }
}

extension Okta.TrustedOriginScope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cors
        case iframeEmbed
        case redirect
        case other(String)
    }
}
