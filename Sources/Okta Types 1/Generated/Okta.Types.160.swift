import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventHookChannelConfig: Hashable, Sendable, JSON.Coded {
        public var uri: String
        @Named("authScheme")
        public var authScheme: Okta.EventHookChannelConfigAuthScheme?
        public var headers: [Okta.EventHookChannelConfigHeader?]?
        public var method: String?

        public init(uri: String, authScheme: Okta.EventHookChannelConfigAuthScheme? = nil, headers: [Okta.EventHookChannelConfigHeader?]? = nil, method: String? = nil) {
            self.uri = uri
            self.authScheme = authScheme
            self.headers = headers
            self.method = method
        }
    }
}
