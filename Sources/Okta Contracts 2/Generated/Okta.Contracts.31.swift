import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.BotProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.BotProtectionConfiguration
            func create(_ request: OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create) async throws(Okta.Failure) -> Okta.BotProtectionConfiguration
        }
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration: HTTP.Interface {}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bot-protection/configuration"
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/bot-protection/configuration"
        HTTP.Body.json(OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration {
    public enum Request {}
}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var level: OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Level
        public var mode: OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Mode
        @Named("enforcementType")
        public var enforcementType: String?
        @Named("supportedFlows")
        public var supportedFlows: [OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.SupportedFlows]?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            level: OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Level,
            mode: OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Mode,
            enforcementType: String? = nil,
            supportedFlows: [OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.SupportedFlows]? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.level = level
            self.mode = mode
            self.enforcementType = enforcementType
            self.supportedFlows = supportedFlows
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "HIGH": .high
            case "LOW": .low
            case "MEDIUM": .medium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .high: "HIGH"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENFORCED": .enforced
            case "LOG_ONLY": .logOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enforced: "ENFORCED"
        case .logOnly: "LOG_ONLY"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create.SupportedFlows {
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

extension OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case high
        case low
        case medium
        case other(String)
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enforced
        case logOnly
        case other(String)
    }
}

extension OktaContracts2.Api.V1.BotProtection.Configuration.Request.Create {
    public enum SupportedFlows: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signIn
        case sspr
        case ssr
        case other(String)
    }
}
