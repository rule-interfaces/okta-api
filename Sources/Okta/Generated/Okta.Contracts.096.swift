public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public struct Csrs: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public var csrs: Okta.Path.Api.V1.IdpsStep.Credentials.Csrs { .init(contract: contract, idpId: idpId) }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.Csrs {
    public func list() async throws(Okta.Failure) -> [Okta.IdPCsr] { try await self.contract.api.v1.idps.credentials.csrs.list(idpId: self.idpId) }

    public func create(subject: Okta.CsrMetadataSubject? = nil, subjectAltNames: Okta.CsrMetadataSubjectAltNames? = nil) async throws(Okta.Failure) -> Okta.IdPCsr {
        try await self.contract.api.v1.idps.credentials.csrs.create(idpId: self.idpId, OktaContracts4.Api.V1.Idps.Credentials.Csrs.Request.Create(subject: subject, subjectAltNames: subjectAltNames))
    }
}
