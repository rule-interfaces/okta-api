public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamLinksSelfAndLifecycle: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.LogStreamSelfLink
        public var activate: Okta.LogStreamActivateLink?
        public var deactivate: Okta.LogStreamDeactivateLink?

        public init(self _self: Okta.LogStreamSelfLink, activate: Okta.LogStreamActivateLink? = nil, deactivate: Okta.LogStreamDeactivateLink? = nil) {
            self.`self` = _self
            self.activate = activate
            self.deactivate = deactivate
        }
    }
}
