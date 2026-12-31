import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAPIServiceIntegrationInstance: Hashable, Sendable, JSON.Coded {
        @Named("configGuideUrl")
        public var configGuideUrl: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("createdBy")
        public var createdBy: String?
        @Named("grantedScopes")
        public var grantedScopes: [String]?
        public var id: String?
        public var name: String?
        public var properties: [String: Okta.PostAPIServiceIntegrationInstance.Properties]?
        public var type: String?
        @Named("_links")
        public var links: Okta.APIServiceIntegrationLinks?
        @Named("clientSecret")
        public var clientSecret: String?

        public init(
            configGuideUrl: String? = nil,
            createdAt: String? = nil,
            createdBy: String? = nil,
            grantedScopes: [String]? = nil,
            id: String? = nil,
            name: String? = nil,
            properties: [String: Okta.PostAPIServiceIntegrationInstance.Properties]? = nil,
            type: String? = nil,
            links: Okta.APIServiceIntegrationLinks? = nil,
            clientSecret: String? = nil
        ) {
            self.configGuideUrl = configGuideUrl
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.grantedScopes = grantedScopes
            self.id = id
            self.name = name
            self.properties = properties
            self.type = type
            self.links = links
            self.clientSecret = clientSecret
        }
    }
}

extension Okta.PostAPIServiceIntegrationInstance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}
