public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEventsProviderSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var issuer: String?
        public var jwksUrl: String?
        public var wellKnownUrl: String?

        public init(issuer: String? = nil, jwksUrl: String? = nil, wellKnownUrl: String? = nil) {
            self.issuer = issuer
            self.jwksUrl = jwksUrl
            self.wellKnownUrl = wellKnownUrl
        }
    }
}
