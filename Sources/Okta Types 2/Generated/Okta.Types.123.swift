import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderCredentialResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var id: String?
        @Named("isPrimaryProvider")
        public var isPrimaryProvider: Bool?
        @Named("providerCapability")
        public var providerCapability: String?
        @Named("providerName")
        public var providerName: Okta.CustomTelephonyProviderCredentialResponse.ProviderName?
        @Named("providerSettings")
        public var providerSettings: Okta.CustomTelephonyProviderSettings?
        @Named("providerSid")
        public var providerSid: String?

        public init(
            enabled: Bool? = nil,
            id: String? = nil,
            isPrimaryProvider: Bool? = nil,
            providerCapability: String? = nil,
            providerName: Okta.CustomTelephonyProviderCredentialResponse.ProviderName? = nil,
            providerSettings: Okta.CustomTelephonyProviderSettings? = nil,
            providerSid: String? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.isPrimaryProvider = isPrimaryProvider
            self.providerCapability = providerCapability
            self.providerName = providerName
            self.providerSettings = providerSettings
            self.providerSid = providerSid
        }
    }
}

extension Okta.CustomTelephonyProviderCredentialResponse.ProviderName {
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

extension Okta.CustomTelephonyProviderCredentialResponse {
    public enum ProviderName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case telesign
        case other(String)
    }
}
