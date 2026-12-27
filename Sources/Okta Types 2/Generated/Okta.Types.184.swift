public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyLinks: Hashable, Sendable, JSON.Coded {
        public var activate: Okta.HrefObjectActivateLink?
        public var deactivate: Okta.HrefObjectDeactivateLink?
        public var mappings: Okta.HrefObjectMappingsLink?
        public var rules: Okta.HrefObjectRulesLink?
        public var `self`: Okta.HrefObjectSelfLink?

        public init(
            activate: Okta.HrefObjectActivateLink? = nil,
            deactivate: Okta.HrefObjectDeactivateLink? = nil,
            mappings: Okta.HrefObjectMappingsLink? = nil,
            rules: Okta.HrefObjectRulesLink? = nil,
            self _self: Okta.HrefObjectSelfLink? = nil
        ) {
            self.activate = activate
            self.deactivate = deactivate
            self.mappings = mappings
            self.rules = rules
            self.`self` = _self
        }
    }
}
