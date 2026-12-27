public import Okta_Types

extension Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
        package let methodType: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep {
    public var lifecycle: Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep.Lifecycle { .init(contract: contract, authenticatorId: authenticatorId, methodType: methodType) }
}
