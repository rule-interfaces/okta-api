import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderSettingsTwilioMessagingService: Hashable, Sendable, JSON.Coded {
        @Named("twilioMessageSid")
        public var twilioMessageSid: String?

        public init(twilioMessageSid: String? = nil) {
            self.twilioMessageSid = twilioMessageSid
        }
    }
}
