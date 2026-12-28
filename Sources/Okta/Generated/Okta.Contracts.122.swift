public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.PoliciesStep {
    public struct Mappings: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep {
    public var mappings: Okta.Path.Api.V1.PoliciesStep.Mappings { .init(contract: contract, policyId: policyId) }
}

extension Okta.Path.Api.V1.PoliciesStep.Mappings {
    public func list() async throws(Okta.Failure) -> [Okta.PolicyMapping] { try await self.contract.api.v1.policies.mappings.list(policyId: self.policyId) }

    public func create(resourceId: String? = nil, resourceType: String? = nil) async throws(Okta.Failure) -> Okta.PolicyMapping {
        try await self.contract.api.v1.policies.mappings.create(policyId: self.policyId, OktaContracts4.Api.V1.Policies.Mappings.Request.Create(resourceId: resourceId, resourceType: resourceType))
    }
}
