import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle.Deactivate { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.lifecycle.deactivate(authServerId: self.authServerId) }
}
