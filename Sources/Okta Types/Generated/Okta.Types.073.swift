import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAerialConsentDetails: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("grantedBy")
        public var grantedBy: String?
        @Named("grantedDate")
        public var grantedDate: String?
        @Named("_links")
        public var links: Okta.LinksAerialConsentGranted?

        public init(accountId: String, grantedBy: String? = nil, grantedDate: String? = nil, links: Okta.LinksAerialConsentGranted? = nil) {
            self.accountId = accountId
            self.grantedBy = grantedBy
            self.grantedDate = grantedDate
            self.links = links
        }
    }
}
