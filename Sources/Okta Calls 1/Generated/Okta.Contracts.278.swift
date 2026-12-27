import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct Clients: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var clients: Okta.Path.Api.V1.AuthorizationServersStep.Clients { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Clients {
    public func list() async throws(Okta.Failure) -> [Okta.OAuth2Client] { try await self.contract.api.v1.authorizationServers.clients.list(authServerId: self.authServerId) }
}
