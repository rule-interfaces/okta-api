public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.PoliciesStep {
    public struct MappingsStep: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
        package let mappingId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep {
    public func mappings(_ mappingId: String) -> Okta.Path.Api.V1.PoliciesStep.MappingsStep { .init(contract: contract, policyId: policyId, mappingId: mappingId) }
}

extension Okta.Path.Api.V1.PoliciesStep.MappingsStep {
    public func get() async throws(Okta.Failure) -> Okta.PolicyMapping { try await self.contract.api.v1.policies.mappings.get(policyId: self.policyId, mappingId: self.mappingId) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.policies.mappings.delete(policyId: self.policyId, mappingId: self.mappingId) }
}
