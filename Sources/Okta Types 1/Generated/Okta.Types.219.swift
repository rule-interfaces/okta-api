import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderSettingsTwilioVerify: Hashable, Sendable, JSON.Coded {
        @Named("twilioVerifySid")
        public var twilioVerifySid: String?

        public init(twilioVerifySid: String? = nil) {
            self.twilioVerifySid = twilioVerifySid
        }
    }
}
