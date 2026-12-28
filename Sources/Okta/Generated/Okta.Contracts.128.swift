public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle.Activate { .init(contract: contract, policyId: policyId, ruleId: ruleId) }
}

extension Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.policies.rules.lifecycle.activate(policyId: self.policyId, ruleId: self.ruleId) }
}
