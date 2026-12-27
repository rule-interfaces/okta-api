public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksGovernanceSources: Hashable, Sendable, JSON.Coded {
        public var assignee: Okta.HrefObjectUserLink?
        public var `self`: Okta.HrefObjectSelfLink?

        public init(assignee: Okta.HrefObjectUserLink? = nil, self _self: Okta.HrefObjectSelfLink? = nil) {
            self.assignee = assignee
            self.`self` = _self
        }
    }
}
