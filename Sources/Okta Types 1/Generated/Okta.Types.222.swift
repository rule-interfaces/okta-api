import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTelephonyProviderSettingsTwilioCallerId: Hashable, Sendable, JSON.Coded {
        @Named("twilioCallerId")
        public var twilioCallerId: String?

        public init(twilioCallerId: String? = nil) {
            self.twilioCallerId = twilioCallerId
        }
    }
}
