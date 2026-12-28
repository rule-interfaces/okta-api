public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSRLinks: Hashable, Sendable, JSON.Coded {
        public var publish: Okta.HrefCsrPublishLink?
        public var `self`: Okta.HrefCsrSelfLink?

        public init(publish: Okta.HrefCsrPublishLink? = nil, self _self: Okta.HrefCsrSelfLink? = nil) {
            self.publish = publish
            self.`self` = _self
        }
    }
}
