import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderSettingsTelesignServiceSms: Hashable, Sendable, JSON.Coded {
        @Named("telesignService")
        public var telesignService: Okta.CustomTelephonyProviderSettingsTelesignServiceSms.TelesignService?

        public init(telesignService: Okta.CustomTelephonyProviderSettingsTelesignServiceSms.TelesignService? = nil) {
            self.telesignService = telesignService
        }
    }
}

extension Okta.CustomTelephonyProviderSettingsTelesignServiceSms.TelesignService {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "telesignMessagingService": .telesignMessagingService
            case "telesignVerifyService": .telesignVerifyService
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .telesignMessagingService: "telesignMessagingService"
        case .telesignVerifyService: "telesignVerifyService"
        case .other(let value): value
        }
    }
}

extension Okta.CustomTelephonyProviderSettingsTelesignServiceSms {
    public enum TelesignService: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case telesignMessagingService
        case telesignVerifyService
        case other(String)
    }
}
