public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksSelf: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil) {
            self.`self` = _self
        }
    }
}
