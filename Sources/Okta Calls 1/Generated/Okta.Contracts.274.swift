public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
        package let methodType: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep.Lifecycle.Deactivate { .init(contract: contract, authenticatorId: authenticatorId, methodType: methodType) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate.Reply.CallAsFunction {
        try await self.contract.api.v1.authenticators.methods.lifecycle.deactivate(authenticatorId: self.authenticatorId, methodType: self.methodType)
    }
}
