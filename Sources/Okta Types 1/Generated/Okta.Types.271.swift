import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml11ApplicationSettingsSignOn: Hashable, Sendable, JSON.Coded {
        @Named("audienceOverride")
        public var audienceOverride: String?
        @Named("defaultRelayState")
        public var defaultRelayState: String?
        @Named("recipientOverride")
        public var recipientOverride: String?
        @Named("ssoAcsUrlOverride")
        public var ssoAcsUrlOverride: String?

        public init(audienceOverride: String? = nil, defaultRelayState: String? = nil, recipientOverride: String? = nil, ssoAcsUrlOverride: String? = nil) {
            self.audienceOverride = audienceOverride
            self.defaultRelayState = defaultRelayState
            self.recipientOverride = recipientOverride
            self.ssoAcsUrlOverride = ssoAcsUrlOverride
        }
    }
}
