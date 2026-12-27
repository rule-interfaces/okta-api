public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var lifecycle: Okta.Path.Api.V1.AuthorizationServersStep.Lifecycle { .init(contract: contract, authServerId: authServerId) }
}
