import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogActor: Hashable, Sendable, JSON.Coded {
        @Named("alternateId")
        public var alternateId: String?
        @Named("detailEntry")
        public var detailEntry: JSON?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        public var type: String?

        public init(alternateId: String? = nil, detailEntry: JSON? = nil, displayName: String? = nil, id: String? = nil, type: String? = nil) {
            self.alternateId = alternateId
            self.detailEntry = detailEntry
            self.displayName = displayName
            self.id = id
            self.type = type
        }
    }
}
