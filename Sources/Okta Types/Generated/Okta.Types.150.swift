public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulatePolicyResult: Hashable, Sendable, JSON.Coded {
        public var policies: [Okta.SimulateResultPoliciesItems]?

        public init(policies: [Okta.SimulateResultPoliciesItems]? = nil) {
            self.policies = policies
        }
    }
}
