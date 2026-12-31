public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderSettings: Hashable, Sendable, JSON.Coded {
        public var call: Okta.CustomTelephonyProviderSettings.Call?
        public var sms: Okta.CustomTelephonyProviderSettings.Sms?

        public init(call: Okta.CustomTelephonyProviderSettings.Call? = nil, sms: Okta.CustomTelephonyProviderSettings.Sms? = nil) {
            self.call = call
            self.sms = sms
        }
    }
}

extension Okta.CustomTelephonyProviderSettings.Call {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .customTelephonyProviderSettingsTwilioVerify(try Okta.CustomTelephonyProviderSettingsTwilioVerify.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .customTelephonyProviderSettingsTwilioPhoneNumber(try Okta.CustomTelephonyProviderSettingsTwilioPhoneNumber.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .customTelephonyProviderSettingsTwilioCallerId(try Okta.CustomTelephonyProviderSettingsTwilioCallerId.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .customTelephonyProviderSettingsTelesignServiceCall(try Okta.CustomTelephonyProviderSettingsTelesignServiceCall.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customTelephonyProviderSettingsTwilioVerify(let value): try Okta.CustomTelephonyProviderSettingsTwilioVerify.coder.json(value)
                case .customTelephonyProviderSettingsTwilioPhoneNumber(let value): try Okta.CustomTelephonyProviderSettingsTwilioPhoneNumber.coder.json(value)
                case .customTelephonyProviderSettingsTwilioCallerId(let value): try Okta.CustomTelephonyProviderSettingsTwilioCallerId.coder.json(value)
                case .customTelephonyProviderSettingsTelesignServiceCall(let value): try Okta.CustomTelephonyProviderSettingsTelesignServiceCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.CustomTelephonyProviderSettings.Sms {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .customTelephonyProviderSettingsTwilioVerify(try Okta.CustomTelephonyProviderSettingsTwilioVerify.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .customTelephonyProviderSettingsTwilioPhoneNumber(try Okta.CustomTelephonyProviderSettingsTwilioPhoneNumber.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .customTelephonyProviderSettingsTwilioMessagingService(try Okta.CustomTelephonyProviderSettingsTwilioMessagingService.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .customTelephonyProviderSettingsTelesignServiceSms(try Okta.CustomTelephonyProviderSettingsTelesignServiceSms.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customTelephonyProviderSettingsTwilioVerify(let value): try Okta.CustomTelephonyProviderSettingsTwilioVerify.coder.json(value)
                case .customTelephonyProviderSettingsTwilioPhoneNumber(let value): try Okta.CustomTelephonyProviderSettingsTwilioPhoneNumber.coder.json(value)
                case .customTelephonyProviderSettingsTwilioMessagingService(let value): try Okta.CustomTelephonyProviderSettingsTwilioMessagingService.coder.json(value)
                case .customTelephonyProviderSettingsTelesignServiceSms(let value): try Okta.CustomTelephonyProviderSettingsTelesignServiceSms.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.CustomTelephonyProviderSettings {
    public enum Call: Hashable, Sendable, JSON.Coded {
        indirect case customTelephonyProviderSettingsTwilioVerify(Okta.CustomTelephonyProviderSettingsTwilioVerify)
        indirect case customTelephonyProviderSettingsTwilioPhoneNumber(Okta.CustomTelephonyProviderSettingsTwilioPhoneNumber)
        indirect case customTelephonyProviderSettingsTwilioCallerId(Okta.CustomTelephonyProviderSettingsTwilioCallerId)
        indirect case customTelephonyProviderSettingsTelesignServiceCall(Okta.CustomTelephonyProviderSettingsTelesignServiceCall)
        case other(JSON)
    }
}

extension Okta.CustomTelephonyProviderSettings {
    public enum Sms: Hashable, Sendable, JSON.Coded {
        indirect case customTelephonyProviderSettingsTwilioVerify(Okta.CustomTelephonyProviderSettingsTwilioVerify)
        indirect case customTelephonyProviderSettingsTwilioPhoneNumber(Okta.CustomTelephonyProviderSettingsTwilioPhoneNumber)
        indirect case customTelephonyProviderSettingsTwilioMessagingService(Okta.CustomTelephonyProviderSettingsTwilioMessagingService)
        indirect case customTelephonyProviderSettingsTelesignServiceSms(Okta.CustomTelephonyProviderSettingsTelesignServiceSms)
        case other(JSON)
    }
}
