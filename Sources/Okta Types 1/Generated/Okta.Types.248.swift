public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HrefCsrSelfLink: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var hints: Okta.CsrSelfHrefHints?

        public init(href: String, hints: Okta.CsrSelfHrefHints? = nil) {
            self.href = href
            self.hints = hints
        }
    }
}
