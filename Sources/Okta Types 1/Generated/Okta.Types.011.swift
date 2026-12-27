public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerResourceHrefObject: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var title: String?

        public init(href: String? = nil, title: String? = nil) {
            self.href = href
            self.title = title
        }
    }
}
