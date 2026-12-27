public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AAGUIDGroupObject: Hashable, Sendable, JSON.Coded {
        public var aaguids: [String]?
        public var name: String?

        public init(aaguids: [String]? = nil, name: String? = nil) {
            self.aaguids = aaguids
            self.name = name
        }
    }
}
