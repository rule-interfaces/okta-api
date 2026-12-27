import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct PoliciesStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func policies(_ policyId: String) -> Okta.Path.Api.V1.AppsStep.PoliciesStep { .init(contract: contract, appId: appId, policyId: policyId) }
}

extension Okta.Path.Api.V1.AppsStep.PoliciesStep {
    public func replace() async throws(Okta.Failure) { try await self.contract.api.v1.apps.policies.replace(appId: self.appId, policyId: self.policyId) }
}
