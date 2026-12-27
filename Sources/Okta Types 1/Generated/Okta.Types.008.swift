import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FederatedClaim: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var expression: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var name: String?

        public init(created: String? = nil, expression: String? = nil, id: String? = nil, lastUpdated: String? = nil, name: String? = nil) {
            self.created = created
            self.expression = expression
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FederatedClaimRequestBody: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var name: String?

        public init(expression: String? = nil, name: String? = nil) {
            self.expression = expression
            self.name = name
        }
    }
}
