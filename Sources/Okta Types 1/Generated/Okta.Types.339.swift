public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [String]?
        public var include: [String]?

        public init(exclude: [String]? = nil, include: [String]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}
