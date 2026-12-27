import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle.Activate { .init(contract: contract, authServerId: authServerId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.lifecycle.activate(authServerId: self.authServerId) }
}
