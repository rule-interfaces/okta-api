public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HrefCsrPublishLink: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var hints: Okta.CsrPublishHrefHints?

        public init(href: String, hints: Okta.CsrPublishHrefHints? = nil) {
            self.href = href
            self.hints = hints
        }
    }
}
