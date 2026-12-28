public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.IdpsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.IdpsStep.Lifecycle.Deactivate { .init(contract: contract, idpId: idpId) }
}

extension Okta.Path.Api.V1.IdpsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.IdentityProvider { try await self.contract.api.v1.idps.lifecycle.deactivate(idpId: self.idpId) }
}
