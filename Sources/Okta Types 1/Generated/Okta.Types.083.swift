public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEventsProviderSettingsSSFCompliant: Hashable, Sendable, JSON.Coded {
        public var wellKnownUrl: String

        public init(wellKnownUrl: String) {
            self.wellKnownUrl = wellKnownUrl
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEventsProviderSettingsNonSSFCompliant: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var jwksUrl: String

        public init(issuer: String, jwksUrl: String) {
            self.issuer = issuer
            self.jwksUrl = jwksUrl
        }
    }
}
