import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleGovernance: Hashable, Sendable, JSON.Coded {
        public var grants: [Okta.RoleGovernanceSource]?
        @Named("_links")
        public var links: Okta.LinksGovernanceSources?

        public init(grants: [Okta.RoleGovernanceSource]? = nil, links: Okta.LinksGovernanceSources? = nil) {
            self.grants = grants
            self.links = links
        }
    }
}
