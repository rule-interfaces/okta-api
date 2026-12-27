public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public struct Methods: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public var methods: Okta.Path.Api.V1.AuthenticatorsStep.Methods { .init(contract: contract, authenticatorId: authenticatorId) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.Methods {
    public func list() async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Authenticators.Methods.Reply.List] {
        try await self.contract.api.v1.authenticators.methods.list(authenticatorId: self.authenticatorId)
    }
}
