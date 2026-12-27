import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogTarget: Hashable, Sendable, JSON.Coded {
        @Named("alternateId")
        public var alternateId: String?
        @Named("changeDetails")
        public var changeDetails: Okta.LogTarget.ChangeDetails?
        @Named("detailEntry")
        public var detailEntry: JSON?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        public var type: String?

        public init(alternateId: String? = nil, changeDetails: Okta.LogTarget.ChangeDetails? = nil, detailEntry: JSON? = nil, displayName: String? = nil, id: String? = nil, type: String? = nil) {
            self.alternateId = alternateId
            self.changeDetails = changeDetails
            self.detailEntry = detailEntry
            self.displayName = displayName
            self.id = id
            self.type = type
        }
    }
}

extension Okta.LogTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeDetails: Hashable, Sendable, JSON.Coded {
        public var from: JSON?
        public var to: JSON?

        public init(from: JSON? = nil, to: JSON? = nil) {
            self.from = from
            self.to = to
        }
    }
}
