public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ClaimConditions: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?

        public init(scopes: [String]? = nil) {
            self.scopes = scopes
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerPolicyConditions: Hashable, Sendable, JSON.Coded {
        public var clients: Okta.ClientPolicyCondition?

        public init(clients: Okta.ClientPolicyCondition? = nil) {
            self.clients = clients
        }
    }
}
