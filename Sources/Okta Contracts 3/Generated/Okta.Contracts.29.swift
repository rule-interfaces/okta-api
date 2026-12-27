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

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FirstPartyAppSettings: FirstPartyAppSettings.Interface, Sendable {
        public protocol Interface {
            func get(appName: String) async throws(Okta.Failure) -> Okta.AdminConsoleSettings
            func replace(appName: String, _ request: OktaContracts3.Api.V1.FirstPartyAppSettings.Request.Replace) async throws(Okta.Failure) -> Okta.AdminConsoleSettings
        }
    }
}

extension OktaContracts3.Api.V1.FirstPartyAppSettings: HTTP.Interface {}

extension OktaContracts3.Api.V1.FirstPartyAppSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/first-party-app-settings"
        \.appName
    }
}

extension OktaContracts3.Api.V1.FirstPartyAppSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/first-party-app-settings"
        \.appName
        HTTP.Body.json(OktaContracts3.Api.V1.FirstPartyAppSettings.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.FirstPartyAppSettings {
    public enum Request {}
}

extension OktaContracts3.Api.V1.FirstPartyAppSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("sessionIdleTimeoutMinutes")
        public var sessionIdleTimeoutMinutes: Int64?
        @Named("sessionMaxLifetimeMinutes")
        public var sessionMaxLifetimeMinutes: Int64?

        public init(sessionIdleTimeoutMinutes: Int64? = nil, sessionMaxLifetimeMinutes: Int64? = nil) {
            self.sessionIdleTimeoutMinutes = sessionIdleTimeoutMinutes
            self.sessionMaxLifetimeMinutes = sessionMaxLifetimeMinutes
        }
    }
}
