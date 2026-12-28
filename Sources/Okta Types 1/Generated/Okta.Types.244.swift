public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HrefObjectAuthorizeLink: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var hints: Okta.HrefHintsGuidanceObject?

        public init(href: String, hints: Okta.HrefHintsGuidanceObject? = nil) {
            self.href = href
            self.hints = hints
        }
    }
}
