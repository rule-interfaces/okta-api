import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyAccountLinkFilterUsers: Hashable, Sendable, JSON.Coded {
        public var exclude: [String]?
        @Named("excludeAdmins")
        public var excludeAdmins: Bool?

        public init(exclude: [String]? = nil, excludeAdmins: Bool? = nil) {
            self.exclude = exclude
            self.excludeAdmins = excludeAdmins
        }
    }
}
