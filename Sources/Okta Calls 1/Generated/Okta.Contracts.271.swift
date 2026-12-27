public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public struct MethodsStep: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
        package let methodType: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public func methods(_ methodType: String) -> Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep { .init(contract: contract, authenticatorId: authenticatorId, methodType: methodType) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.MethodsStep {
    public func get() async throws(Okta.Failure) -> OktaContracts1.Api.V1.Authenticators.Methods.Reply.Get {
        try await self.contract.api.v1.authenticators.methods.get(authenticatorId: self.authenticatorId, methodType: self.methodType)
    }

    public func replace(_ request: OktaContracts1.Api.V1.Authenticators.Methods.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Authenticators.Methods.Reply.Replace {
        try await self.contract.api.v1.authenticators.methods.replace(authenticatorId: self.authenticatorId, methodType: self.methodType, request)
    }

    public func verifyRpIdDomain() async throws(Okta.Failure) {
        try await self.contract.api.v1.authenticators.methods.verifyRpIdDomain(authenticatorId: self.authenticatorId, methodType: self.methodType)
    }
}
