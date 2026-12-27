import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAerialConsentRevoked: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Okta.LinksAerialConsentRevoked?

        public init(links: Okta.LinksAerialConsentRevoked? = nil) {
            self.links = links
        }
    }
}
