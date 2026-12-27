public import Okta_Types

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public var lifecycle: Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle { .init(contract: contract, authenticatorId: authenticatorId) }
}
