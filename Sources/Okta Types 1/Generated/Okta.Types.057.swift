import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentitySourceUserProfileForDelete: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?

        public init(externalId: String? = nil) {
            self.externalId = externalId
        }
    }
}
