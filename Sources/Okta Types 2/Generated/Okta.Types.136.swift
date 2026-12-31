import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIServiceIntegrationInstanceSecret: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String
        public var created: String
        public var id: String
        @Named("lastUpdated")
        public var lastUpdated: String
        public var secretHash: String
        public var status: Okta.APIServiceIntegrationInstanceSecret.Status
        @Named("_links")
        public var links: Okta.APIServiceIntegrationSecretLinks

        public init(
            clientSecret: String,
            created: String,
            id: String,
            lastUpdated: String,
            secretHash: String,
            status: Okta.APIServiceIntegrationInstanceSecret.Status,
            links: Okta.APIServiceIntegrationSecretLinks
        ) {
            self.clientSecret = clientSecret
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.secretHash = secretHash
            self.status = status
            self.links = links
        }
    }
}

extension Okta.APIServiceIntegrationInstanceSecret.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.APIServiceIntegrationInstanceSecret {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
