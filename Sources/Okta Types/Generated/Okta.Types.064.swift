import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProfileMappings: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var source: Okta.ProfileMappingSource?
        public var target: Okta.ProfileMappingTarget?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(id: String? = nil, source: Okta.ProfileMappingSource? = nil, target: Okta.ProfileMappingTarget? = nil, links: Okta.LinksSelf? = nil) {
            self.id = id
            self.source = source
            self.target = target
            self.links = links
        }
    }
}
