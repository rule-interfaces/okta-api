public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningConditions: Hashable, Sendable, JSON.Coded {
        public var deprovisioned: Okta.ProvisioningDeprovisionedCondition?
        public var suspended: Okta.ProvisioningSuspendedCondition?

        public init(deprovisioned: Okta.ProvisioningDeprovisionedCondition? = nil, suspended: Okta.ProvisioningSuspendedCondition? = nil) {
            self.deprovisioned = deprovisioned
            self.suspended = suspended
        }
    }
}
