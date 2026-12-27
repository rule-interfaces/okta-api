public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OSAccountLinks: Hashable, Sendable, JSON.Coded {
        public var device: Okta.HrefObject?
        public var `self`: Okta.HrefObject?

        public init(device: Okta.HrefObject? = nil, self _self: Okta.HrefObject? = nil) {
            self.device = device
            self.`self` = _self
        }
    }
}
