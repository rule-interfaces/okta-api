public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle.Deactivate { .init(contract: contract, policyId: policyId, ruleId: ruleId) }
}

extension Okta.Path.Api.V1.PoliciesStep.RulesStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.policies.rules.lifecycle.deactivate(policyId: self.policyId, ruleId: self.ruleId) }
}
