import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationExpressConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("enabledCapabilities")
        public var enabledCapabilities: [Okta.ApplicationExpressConfiguration.EnabledCapabilities]?
        @Named("supportedCapabilities")
        public var supportedCapabilities: [Okta.ApplicationExpressConfiguration.SupportedCapabilities]?

        public init(
            enabledCapabilities: [Okta.ApplicationExpressConfiguration.EnabledCapabilities]? = nil,
            supportedCapabilities: [Okta.ApplicationExpressConfiguration.SupportedCapabilities]? = nil
        ) {
            self.enabledCapabilities = enabledCapabilities
            self.supportedCapabilities = supportedCapabilities
        }
    }
}

extension Okta.ApplicationExpressConfiguration.EnabledCapabilities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONING": .provisioning
            case "SSO": .sso
            case "UNIVERSAL_LOGOUT": .universalLogout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "PROVISIONING"
        case .sso: "SSO"
        case .universalLogout: "UNIVERSAL_LOGOUT"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationExpressConfiguration.SupportedCapabilities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONING": .provisioning
            case "SSO": .sso
            case "UNIVERSAL_LOGOUT": .universalLogout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "PROVISIONING"
        case .sso: "SSO"
        case .universalLogout: "UNIVERSAL_LOGOUT"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationExpressConfiguration {
    public enum EnabledCapabilities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case sso
        case universalLogout
        case other(String)
    }
}

extension Okta.ApplicationExpressConfiguration {
    public enum SupportedCapabilities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case sso
        case universalLogout
        case other(String)
    }
}
