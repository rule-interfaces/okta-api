import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoLoginApplicationSettingsSignOn: Hashable, Sendable, JSON.Coded {
        @Named("loginUrl")
        public var loginUrl: String
        @Named("redirectUrl")
        public var redirectUrl: String?

        public init(loginUrl: String, redirectUrl: String? = nil) {
            self.loginUrl = loginUrl
            self.redirectUrl = redirectUrl
        }
    }
}
