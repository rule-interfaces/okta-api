public import Okta_Types

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep {
    public var lifecycle: Okta.Path.Api.V1.AuthorizationServersStep.Resourceservercredentials.KeysStep.Lifecycle { .init(contract: contract, authServerId: authServerId, keyId: keyId) }
}
