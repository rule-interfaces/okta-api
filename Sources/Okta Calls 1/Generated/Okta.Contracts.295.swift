import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct AssociatedServersStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let associatedServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public func associatedServers(_ associatedServerId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.AssociatedServersStep {
        .init(contract: contract, authServerId: authServerId, associatedServerId: associatedServerId)
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.AssociatedServersStep {
    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.authorizationServers.associatedServers.delete(authServerId: self.authServerId, associatedServerId: self.associatedServerId)
    }
}
