import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WellKnownURIArrayResponse: Hashable, Sendable, JSON.Coded {
        public var representation: [JSON]?
        @Named("_links")
        public var links: Okta.WellKnownURIArrayResponse.Links?

        public init(representation: [JSON]? = nil, links: Okta.WellKnownURIArrayResponse.Links? = nil) {
            self.representation = representation
            self.links = links
        }
    }
}

extension Okta.WellKnownURIArrayResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil) {
            self.`self` = _self
        }
    }
}
