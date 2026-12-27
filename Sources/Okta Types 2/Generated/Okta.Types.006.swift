public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiToken: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("clientName")
        public var clientName: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var network: Okta.ApiToken.Network?
        @Named("tokenWindow")
        public var tokenWindow: String?
        @Named("userId")
        public var userId: String?
        @Named("_link")
        public var link: Okta.LinksSelf?

        public init(
            name: String,
            clientName: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            network: Okta.ApiToken.Network? = nil,
            tokenWindow: String? = nil,
            userId: String? = nil,
            link: Okta.LinksSelf? = nil
        ) {
            self.name = name
            self.clientName = clientName
            self.created = created
            self.expiresAt = expiresAt
            self.id = id
            self.lastUpdated = lastUpdated
            self.network = network
            self.tokenWindow = tokenWindow
            self.userId = userId
            self.link = link
        }
    }
}

extension Okta.ApiToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Network: Hashable, Sendable, JSON.Coded {
        public var connection: String?
        public var include: [String]?
        public var exclude: [String]?

        public init(connection: String? = nil, include: [String]? = nil, exclude: [String]? = nil) {
            self.connection = connection
            self.include = include
            self.exclude = exclude
        }
    }
}
