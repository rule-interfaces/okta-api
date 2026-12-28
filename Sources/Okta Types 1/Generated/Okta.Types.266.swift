import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicApplicationSettingsApplication: Hashable, Sendable, JSON.Coded {
        @Named("authURL")
        public var authUrl: String
        public var url: String

        public init(authUrl: String, url: String) {
            self.authUrl = authUrl
            self.url = url
        }
    }
}
