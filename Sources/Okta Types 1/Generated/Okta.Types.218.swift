import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignUserToRealm: Hashable, Sendable, JSON.Coded {
        @Named("realmId")
        public var realmId: String?

        public init(realmId: String? = nil) {
            self.realmId = realmId
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expression: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}
