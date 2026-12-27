public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityEventsProviders: SecurityEventsProviders.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle { get }
            func list() async throws(Okta.Failure) -> [Okta.SecurityEventsProviderResponse]
            func create(_ request: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create) async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse
            func get(securityEventProviderId: String) async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse
            func replace(securityEventProviderId: String, _ request: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace) async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse
            func delete(securityEventProviderId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders: HTTP.Interface {}

extension OktaContracts5.Api.V1.SecurityEventsProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/security-events-providers"
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/security-events-providers"
        HTTP.Body.json(OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/security-events-providers"
        \.securityEventProviderId
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/security-events-providers"
        \.securityEventProviderId
        HTTP.Body.json(OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/security-events-providers"
        \.securityEventProviderId
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders {
    public enum Request {}
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create.Settings
        public var type: String

        public init(name: String, settings: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create.Settings, type: String) {
            self.name = name
            self.settings = settings
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace.Settings
        public var type: String

        public init(name: String, settings: OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace.Settings, type: String) {
            self.name = name
            self.settings = settings
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create.Settings {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Okta.has(json, ["jwks_url", "issuer"]) {
                    return .securityEventsProviderSettingsNonSsfCompliant(try Okta.SecurityEventsProviderSettingsNonSSFCompliant.coder.parse(json: json))
                }
                if json.isObject && Okta.has(json, ["well_known_url"]) {
                    return .securityEventsProviderSettingsSsfCompliant(try Okta.SecurityEventsProviderSettingsSSFCompliant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityEventsProviderSettingsSsfCompliant(let value): try Okta.SecurityEventsProviderSettingsSSFCompliant.coder.json(value)
                case .securityEventsProviderSettingsNonSsfCompliant(let value): try Okta.SecurityEventsProviderSettingsNonSSFCompliant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Request.Create {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case securityEventsProviderSettingsSsfCompliant(Okta.SecurityEventsProviderSettingsSSFCompliant)
        indirect case securityEventsProviderSettingsNonSsfCompliant(Okta.SecurityEventsProviderSettingsNonSSFCompliant)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace.Settings {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Okta.has(json, ["jwks_url", "issuer"]) {
                    return .securityEventsProviderSettingsNonSsfCompliant(try Okta.SecurityEventsProviderSettingsNonSSFCompliant.coder.parse(json: json))
                }
                if json.isObject && Okta.has(json, ["well_known_url"]) {
                    return .securityEventsProviderSettingsSsfCompliant(try Okta.SecurityEventsProviderSettingsSSFCompliant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityEventsProviderSettingsSsfCompliant(let value): try Okta.SecurityEventsProviderSettingsSSFCompliant.coder.json(value)
                case .securityEventsProviderSettingsNonSsfCompliant(let value): try Okta.SecurityEventsProviderSettingsNonSSFCompliant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Request.Replace {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case securityEventsProviderSettingsSsfCompliant(Okta.SecurityEventsProviderSettingsSSFCompliant)
        indirect case securityEventsProviderSettingsNonSsfCompliant(Okta.SecurityEventsProviderSettingsNonSSFCompliant)
        case other(JSON)
    }
}
