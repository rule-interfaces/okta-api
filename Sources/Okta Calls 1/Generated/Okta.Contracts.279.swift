public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct Credentials: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var credentials: Okta.Path.Api.V1.AuthorizationServersStep.Credentials { .init(contract: contract, authServerId: authServerId) }
}
