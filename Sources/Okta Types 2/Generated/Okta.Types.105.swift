import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgCAPTCHASettings: Hashable, Sendable, JSON.Coded {
        @Named("captchaId")
        public var captchaId: String?
        @Named("enabledPages")
        public var enabledPages: [Okta.OrgCAPTCHASettings.EnabledPages]?
        @Named("_links")
        public var links: Okta.OrgCAPTCHASettings.Links?

        public init(captchaId: String? = nil, enabledPages: [Okta.OrgCAPTCHASettings.EnabledPages]? = nil, links: Okta.OrgCAPTCHASettings.Links? = nil) {
            self.captchaId = captchaId
            self.enabledPages = enabledPages
            self.links = links
        }
    }
}

extension Okta.OrgCAPTCHASettings.EnabledPages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIGN_IN": .signIn
            case "SSPR": .sspr
            case "SSR": .ssr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signIn: "SIGN_IN"
        case .sspr: "SSPR"
        case .ssr: "SSR"
        case .other(let value): value
        }
    }
}

extension Okta.OrgCAPTCHASettings {
    public enum EnabledPages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signIn
        case sspr
        case ssr
        case other(String)
    }
}

extension Okta.OrgCAPTCHASettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil) {
            self.`self` = _self
        }
    }
}
