import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle.Activate { .init(contract: contract, authenticatorId: authenticatorId) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.AuthenticatorBase { try await self.contract.api.v1.authenticators.lifecycle.activate(authenticatorId: self.authenticatorId) }
}
