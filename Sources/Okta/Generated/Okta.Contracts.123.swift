public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.PoliciesStep {
    public struct Rules: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep {
    public var rules: Okta.Path.Api.V1.PoliciesStep.Rules { .init(contract: contract, policyId: policyId) }
}

extension Okta.Path.Api.V1.PoliciesStep.Rules {
    public func list(limit: String? = nil) async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Policies.Rules.Reply.List] {
        try await self.contract.api.v1.policies.rules.list(policyId: self.policyId, OktaContracts4.Api.V1.Policies.Rules.Request.ListQuery(limit: limit))
    }

    public func create(
        _ query: OktaContracts4.Api.V1.Policies.Rules.Request.CreateQuery,
        _ request: OktaContracts4.Api.V1.Policies.Rules.Request.CreateBody
    ) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Rules.Reply.Create {
        try await self.contract.api.v1.policies.rules.create(policyId: self.policyId, query, request)
    }
}
