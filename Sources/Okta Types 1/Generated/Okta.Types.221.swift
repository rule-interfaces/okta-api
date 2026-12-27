import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderSettingsTwilioPhoneNumber: Hashable, Sendable, JSON.Coded {
        @Named("twilioPhoneNumber")
        public var twilioPhoneNumber: String?

        public init(twilioPhoneNumber: String? = nil) {
            self.twilioPhoneNumber = twilioPhoneNumber
        }
    }
}
