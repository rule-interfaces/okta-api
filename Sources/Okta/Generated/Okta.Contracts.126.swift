public import Okta_Calls_1

extension Okta.Path.Api.V1.PoliciesStep.RulesStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep.RulesStep {
    public var lifecycle: Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle { .init(contract: contract, policyId: policyId, ruleId: ruleId) }
}
