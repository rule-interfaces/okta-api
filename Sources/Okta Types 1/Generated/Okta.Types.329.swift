public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTypeCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [String]
        public var include: [String]

        public init(exclude: [String], include: [String]) {
            self.exclude = exclude
            self.include = include
        }
    }
}
