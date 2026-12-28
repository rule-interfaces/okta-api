public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public struct CsrsStep: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
        package let idpCsrId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public func csrs(_ idpCsrId: String) -> Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep { .init(contract: contract, idpId: idpId, idpCsrId: idpCsrId) }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep {
    public func get() async throws(Okta.Failure) -> Okta.IdPCsr { try await self.contract.api.v1.idps.credentials.csrs.get(idpId: self.idpId, idpCsrId: self.idpCsrId) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.idps.credentials.csrs.delete(idpId: self.idpId, idpCsrId: self.idpCsrId) }
}
