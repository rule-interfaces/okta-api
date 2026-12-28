public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsrPublishHrefHints: Hashable, Sendable, JSON.Coded {
        public var allow: [String]?

        public init(allow: [String]? = nil) {
            self.allow = allow
        }
    }
}
