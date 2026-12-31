import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedObject: Hashable, Sendable, JSON.Coded {
        public var associated: Okta.LinkedObjectDetails?
        public var primary: Okta.LinkedObjectDetails?
        @Named("_links")
        public var links: Okta.LinkedObjectLinksSelf?

        public init(associated: Okta.LinkedObjectDetails? = nil, primary: Okta.LinkedObjectDetails? = nil, links: Okta.LinkedObjectLinksSelf? = nil) {
            self.associated = associated
            self.primary = primary
            self.links = links
        }
    }
}
