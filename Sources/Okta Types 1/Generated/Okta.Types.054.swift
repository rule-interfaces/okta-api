import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentitySourceGroupProfileForUpsert: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("displayName")
        public var displayName: String?

        public init(description: String? = nil, displayName: String? = nil) {
            self.description = description
            self.displayName = displayName
        }
    }
}
