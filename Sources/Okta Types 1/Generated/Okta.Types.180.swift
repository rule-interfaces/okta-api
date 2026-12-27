import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IDVCredentials: Hashable, Sendable, JSON.Coded {
        public var bearer: Okta.IDVCredentials.Bearer?
        public var client: Okta.IDVCredentials.Client?

        public init(bearer: Okta.IDVCredentials.Bearer? = nil, client: Okta.IDVCredentials.Client? = nil) {
            self.bearer = bearer
            self.client = client
        }
    }
}

extension Okta.IDVCredentials {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bearer: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String

        public init(apiKey: String) {
            self.apiKey = apiKey
        }
    }
}

extension Okta.IDVCredentials {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Client: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String

        public init(clientId: String, clientSecret: String) {
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}
