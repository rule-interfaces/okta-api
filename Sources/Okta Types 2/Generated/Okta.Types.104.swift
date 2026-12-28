public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTypeLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var schema: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, schema: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.schema = schema
        }
    }
}
