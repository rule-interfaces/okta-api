import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileMappingSource: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: String?
        @Named("_links")
        public var links: Okta.SourceLinks?

        public init(id: String? = nil, name: String? = nil, type: String? = nil, links: Okta.SourceLinks? = nil) {
            self.id = id
            self.name = name
            self.type = type
            self.links = links
        }
    }
}
