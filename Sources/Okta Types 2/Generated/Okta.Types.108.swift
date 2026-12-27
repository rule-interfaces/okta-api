import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgContactUser: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String?
        @Named("_links")
        public var links: Okta.OrgContactUser.Links?

        public init(userId: String? = nil, links: Okta.OrgContactUser.Links? = nil) {
            self.userId = userId
            self.links = links
        }
    }
}

extension Okta.OrgContactUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var user: Okta.HrefObjectUserLink?

        public init(user: Okta.HrefObjectUserLink? = nil) {
            self.user = user
        }
    }
}
