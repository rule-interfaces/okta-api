public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep {
    public var lifecycle: Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.RulesStep.Lifecycle { .init(contract: contract, authServerId: authServerId, policyId: policyId, ruleId: ruleId) }
}
