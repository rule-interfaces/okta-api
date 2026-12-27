import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2Client: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientName: String?
        public var clientUri: String?
        public var logoUri: String?
        @Named("_links")
        public var links: Okta.OAuth2Client.Links?

        public init(clientId: String? = nil, clientName: String? = nil, clientUri: String? = nil, logoUri: String? = nil, links: Okta.OAuth2Client.Links? = nil) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientUri = clientUri
            self.logoUri = logoUri
            self.links = links
        }
    }
}

extension Okta.OAuth2Client {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var grants: Okta.GrantResourcesHrefObject?
        public var tokens: Okta.TokenResourcesHrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, grants: Okta.GrantResourcesHrefObject? = nil, tokens: Okta.TokenResourcesHrefObject? = nil) {
            self.`self` = _self
            self.grants = grants
            self.tokens = tokens
        }
    }
}
