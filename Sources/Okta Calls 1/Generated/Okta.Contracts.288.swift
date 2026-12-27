public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public struct Resourceservercredentials: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep {
    public var resourceservercredentials: Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials { .init(contract: contract, authServerId: authServerId) }
}
