import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupsResponseSchema: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        public var profile: Okta.GroupsResponseSchema.Profile?

        public init(externalId: String? = nil, id: String? = nil, profile: Okta.GroupsResponseSchema.Profile? = nil) {
            self.externalId = externalId
            self.id = id
            self.profile = profile
        }
    }
}

extension Okta.GroupsResponseSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.IdentitySourceGroupProfileForUpsert?

        public init(profile: Okta.IdentitySourceGroupProfileForUpsert? = nil) {
            self.profile = profile
        }
    }
}
