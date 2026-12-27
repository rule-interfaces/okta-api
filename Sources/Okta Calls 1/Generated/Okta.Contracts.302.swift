import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.Lifecycle.Activate { .init(contract: contract, authServerId: authServerId, policyId: policyId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.PoliciesStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) {
        try await self.contract.api.v1.authorizationServers.policies.lifecycle.activate(authServerId: self.authServerId, policyId: self.policyId)
    }
}
