public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.PoliciesStep {
    public struct RulesStep: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
        package let ruleId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep {
    public func rules(_ ruleId: String) -> Okta.Path.Api.V1.PoliciesStep.RulesStep { .init(contract: contract, policyId: policyId, ruleId: ruleId) }
}

extension Okta.Path.Api.V1.PoliciesStep.RulesStep {
    public func get() async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Rules.Reply.Get { try await self.contract.api.v1.policies.rules.get(policyId: self.policyId, ruleId: self.ruleId) }

    public func replace(_ request: OktaContracts4.Api.V1.Policies.Rules.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Rules.Reply.Replace {
        try await self.contract.api.v1.policies.rules.replace(policyId: self.policyId, ruleId: self.ruleId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.policies.rules.delete(policyId: self.policyId, ruleId: self.ruleId) }
}
