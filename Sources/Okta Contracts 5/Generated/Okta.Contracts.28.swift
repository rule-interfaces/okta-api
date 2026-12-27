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
public import Okta_Types_2

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TelephonyProviders: TelephonyProviders.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts5.Api.V1.TelephonyProviders.Lifecycle { get }
            func list() async throws(Okta.Failure) -> [Okta.CustomTelephonyProviderCredentialResponse]
            func create(_ request: OktaContracts5.Api.V1.TelephonyProviders.Request.Create) async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse
            func get(customTelephonyProviderId: String) async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse
            func update(
                customTelephonyProviderId: String,
                _ request: OktaContracts5.Api.V1.TelephonyProviders.Request.Update
            ) async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse
            func delete(customTelephonyProviderId: String) async throws(Okta.Failure)
            func setAsPrimary(customTelephonyProviderId: String) async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse
            func test(customTelephonyProviderId: String, _ request: OktaContracts5.Api.V1.TelephonyProviders.Request.Test) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders: HTTP.Interface {}

extension OktaContracts5.Api.V1.TelephonyProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/telephony-providers"
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/telephony-providers"
        HTTP.Body.json(OktaContracts5.Api.V1.TelephonyProviders.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/telephony-providers"
        \.customTelephonyProviderId
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/telephony-providers"
        \.customTelephonyProviderId
        HTTP.Body.json(OktaContracts5.Api.V1.TelephonyProviders.Request.Update.self)
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/telephony-providers"
        \.customTelephonyProviderId
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.SetAsPrimary: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/telephony-providers"
        \.customTelephonyProviderId
        "setAsPrimary"
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Test: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/telephony-providers"
        \.customTelephonyProviderId
        "test"
        HTTP.Body.json(OktaContracts5.Api.V1.TelephonyProviders.Request.Test.self)
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders {
    public enum Request {}
}

extension OktaContracts5.Api.V1.TelephonyProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("providerAuthToken")
        public var providerAuthToken: String?
        @Named("providerCapability")
        public var providerCapability: String?
        @Named("providerName")
        public var providerName: OktaContracts5.Api.V1.TelephonyProviders.Request.Create.ProviderName?
        @Named("providerSettings")
        public var providerSettings: Okta.CustomTelephonyProviderSettings?
        @Named("providerSid")
        public var providerSid: String?

        public init(
            providerAuthToken: String? = nil,
            providerCapability: String? = nil,
            providerName: OktaContracts5.Api.V1.TelephonyProviders.Request.Create.ProviderName? = nil,
            providerSettings: Okta.CustomTelephonyProviderSettings? = nil,
            providerSid: String? = nil
        ) {
            self.providerAuthToken = providerAuthToken
            self.providerCapability = providerCapability
            self.providerName = providerName
            self.providerSettings = providerSettings
            self.providerSid = providerSid
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("providerAuthToken")
        public var providerAuthToken: String?
        @Named("providerSettings")
        public var providerSettings: Okta.CustomTelephonyProviderSettings?
        @Named("providerSid")
        public var providerSid: String?

        public init(id: String? = nil, providerAuthToken: String? = nil, providerSettings: Okta.CustomTelephonyProviderSettings? = nil, providerSid: String? = nil) {
            self.id = id
            self.providerAuthToken = providerAuthToken
            self.providerSettings = providerSettings
            self.providerSid = providerSid
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        @Named("countryCodeIso2")
        public var countryCodeIso2: String?
        public var factor: OktaContracts5.Api.V1.TelephonyProviders.Request.Test.Factor?
        @Named("phoneNumber")
        public var phoneNumber: String?

        public init(countryCodeIso2: String? = nil, factor: OktaContracts5.Api.V1.TelephonyProviders.Request.Test.Factor? = nil, phoneNumber: String? = nil) {
            self.countryCodeIso2 = countryCodeIso2
            self.factor = factor
            self.phoneNumber = phoneNumber
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Request.Create.ProviderName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TWILIO": .twilio
            case "TELESIGN": .telesign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "TWILIO"
        case .telesign: "TELESIGN"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Request.Create {
    public enum ProviderName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case telesign
        case other(String)
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Request.Test.Factor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SMS": .sms
            case "CALL": .call
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "SMS"
        case .call: "CALL"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Request.Test {
    public enum Factor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case call
        case other(String)
    }
}
