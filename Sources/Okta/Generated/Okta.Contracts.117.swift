public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct PoliciesStep: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
    }
}

extension Okta.Path.Api.V1 {
    public func policies(_ policyId: String) -> Okta.Path.Api.V1.PoliciesStep { .init(contract: contract, policyId: policyId) }
}

extension Okta.Path.Api.V1.PoliciesStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Get {
        try await self.contract.api.v1.policies.get(policyId: self.policyId, OktaContracts4.Api.V1.Policies.Request.GetQuery(expand: expand))
    }

    public func replace(_ request: OktaContracts4.Api.V1.Policies.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Replace {
        try await self.contract.api.v1.policies.replace(policyId: self.policyId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.policies.delete(policyId: self.policyId) }

    public func clone() async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Clone { try await self.contract.api.v1.policies.clone(policyId: self.policyId) }
}
