import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2RefreshTokenScope: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        public var name: String?
        @Named("_links")
        public var links: Okta.OAuth2RefreshTokenScope.Links?

        public init(description: String? = nil, displayName: String? = nil, id: String? = nil, name: String? = nil, links: Okta.OAuth2RefreshTokenScope.Links? = nil) {
            self.description = description
            self.displayName = displayName
            self.id = id
            self.name = name
            self.links = links
        }
    }
}

extension Okta.OAuth2RefreshTokenScope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var scope: Okta.OfflineAccessScopeResourceHrefObject?

        public init(scope: Okta.OfflineAccessScopeResourceHrefObject? = nil) {
            self.scope = scope
        }
    }
}
