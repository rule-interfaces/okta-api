public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantResourcesHrefObject: Hashable, Sendable, JSON.Coded {
        public var href: String?

        public init(href: String? = nil) {
            self.href = href
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenResourcesHrefObject: Hashable, Sendable, JSON.Coded {
        public var href: String?

        public init(href: String? = nil) {
            self.href = href
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantTypePolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}
