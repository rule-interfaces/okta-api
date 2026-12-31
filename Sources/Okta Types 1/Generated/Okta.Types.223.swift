import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderSettingsTelesignServiceCall: Hashable, Sendable, JSON.Coded {
        @Named("telesignService")
        public var telesignService: Okta.CustomTelephonyProviderSettingsTelesignServiceCall.TelesignService?

        public init(telesignService: Okta.CustomTelephonyProviderSettingsTelesignServiceCall.TelesignService? = nil) {
            self.telesignService = telesignService
        }
    }
}

extension Okta.CustomTelephonyProviderSettingsTelesignServiceCall.TelesignService {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "telesignVoiceService": .telesignVoiceService
            case "telesignVerifyService": .telesignVerifyService
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .telesignVoiceService: "telesignVoiceService"
        case .telesignVerifyService: "telesignVerifyService"
        case .other(let value): value
        }
    }
}

extension Okta.CustomTelephonyProviderSettingsTelesignServiceCall {
    public enum TelesignService: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case telesignVoiceService
        case telesignVerifyService
        case other(String)
    }
}
