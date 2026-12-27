public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppResourceHrefObject: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var title: String?

        public init(href: String? = nil, title: String? = nil) {
            self.href = href
            self.title = title
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopeResourceHrefObject: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var title: String?

        public init(href: String? = nil, title: String? = nil) {
            self.href = href
            self.title = title
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserResourceHrefObject: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var title: String?

        public init(href: String? = nil, title: String? = nil) {
            self.href = href
            self.title = title
        }
    }
}
