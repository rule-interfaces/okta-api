public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.PoliciesStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.PoliciesStep.Lifecycle.Deactivate { .init(contract: contract, policyId: policyId) }
}

extension Okta.Path.Api.V1.PoliciesStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.policies.lifecycle.deactivate(policyId: self.policyId) }
}
