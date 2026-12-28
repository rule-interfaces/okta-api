import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleLogout: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var issuer: String?
        @Named("logoutUrl")
        public var logoutUrl: String?

        public init(enabled: Bool? = nil, issuer: String? = nil, logoutUrl: String? = nil) {
            self.enabled = enabled
            self.issuer = issuer
            self.logoutUrl = logoutUrl
        }
    }
}
