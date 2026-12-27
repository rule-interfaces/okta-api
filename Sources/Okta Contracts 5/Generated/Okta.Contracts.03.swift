import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.RateLimitSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PerClient: PerClient.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.PerClientRateLimitSettings
            func replace(_ request: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace) async throws(Okta.Failure) -> Okta.PerClientRateLimitSettings
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient: HTTP.Interface {}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/rate-limit-settings/per-client"
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/rate-limit-settings/per-client"
        HTTP.Body.json(OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient {
    public enum Request {}
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("defaultMode")
        public var defaultMode: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.DefaultMode
        @Named("useCaseModeOverrides")
        public var useCaseModeOverrides: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides?

        public init(
            defaultMode: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.DefaultMode,
            useCaseModeOverrides: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides? = nil
        ) {
            self.defaultMode = defaultMode
            self.useCaseModeOverrides = useCaseModeOverrides
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.DefaultMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.LOGINPAGE {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.OAUTH2AUTHORIZE {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.OIEAPPINTENT {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides {
    public enum LOGINPAGE: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides {
    public enum OAUTH2AUTHORIZE: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides {
    public enum OIEAPPINTENT: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace {
    public enum DefaultMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UseCaseModeOverrides: Hashable, Sendable, JSON.Coded {
        @Named("LOGIN_PAGE")
        public var loginPage: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.LOGINPAGE?
        @Named("OAUTH2_AUTHORIZE")
        public var oauth2Authorize: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.OAUTH2AUTHORIZE?
        @Named("OIE_APP_INTENT")
        public var oieAppIntent: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.OIEAPPINTENT?

        public init(
            loginPage: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.LOGINPAGE? = nil,
            oauth2Authorize: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.OAUTH2AUTHORIZE? = nil,
            oieAppIntent: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides.OIEAPPINTENT? = nil
        ) {
            self.loginPage = loginPage
            self.oauth2Authorize = oauth2Authorize
            self.oieAppIntent = oieAppIntent
        }
    }
}
