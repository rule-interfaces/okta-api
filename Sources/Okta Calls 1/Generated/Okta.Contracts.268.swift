import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle.Deactivate { .init(contract: contract, authenticatorId: authenticatorId) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.AuthenticatorBase { try await self.contract.api.v1.authenticators.lifecycle.deactivate(authenticatorId: self.authenticatorId) }
}
