public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookLinksCreate: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var deactivate: Okta.HrefObject?
        public var execute: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, deactivate: Okta.HrefObject? = nil, execute: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.deactivate = deactivate
            self.execute = execute
        }
    }
}
