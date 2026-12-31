import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookHttpConfig: Hashable, Sendable, JSON.Coded {
        @Named("authScheme")
        public var authScheme: Okta.InlineHookChannelConfigAuthSchemeResponse?
        public var headers: [Okta.InlineHookChannelConfigHeaders]?
        public var method: String?
        public var uri: String?

        public init(authScheme: Okta.InlineHookChannelConfigAuthSchemeResponse? = nil, headers: [Okta.InlineHookChannelConfigHeaders]? = nil, method: String? = nil, uri: String? = nil) {
            self.authScheme = authScheme
            self.headers = headers
            self.method = method
            self.uri = uri
        }
    }
}
