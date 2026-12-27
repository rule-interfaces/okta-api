public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct ClientsStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let clientId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public func clients(_ clientId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep { .init(contract: contract, authServerId: authServerId, clientId: clientId) }
}
