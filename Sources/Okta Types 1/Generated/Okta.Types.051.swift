public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HrefObjectResourceSetResourcesLink: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var hints: Okta.HrefHints?
        public var name: String?
        public var templated: Bool?
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(href: String, hints: Okta.HrefHints? = nil, name: String? = nil, templated: Bool? = nil, type: String? = nil, additional: [String: JSON] = [:]) {
            self.href = href
            self.hints = hints
            self.name = name
            self.templated = templated
            self.type = type
            self.additional = additional
        }
    }
}
