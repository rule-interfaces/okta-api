public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedHrefObject: Hashable, Sendable, JSON.Coded {
        public var href: String
        @Rest
        public var additional: [String: JSON]

        public init(href: String, additional: [String: JSON] = [:]) {
            self.href = href
            self.additional = additional
        }
    }
}
