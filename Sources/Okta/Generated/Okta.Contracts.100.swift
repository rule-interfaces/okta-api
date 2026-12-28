public import Byte
public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep.Lifecycle {
    public struct Publish: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
        package let idpCsrId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep.Lifecycle {
    public var publish: Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep.Lifecycle.Publish { .init(contract: contract, idpId: idpId, idpCsrId: idpCsrId) }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.CsrsStep.Lifecycle.Publish {
    public func callAsFunction(_ request: [Byte]) async throws(Okta.Failure) -> Okta.IdPKeyCredential {
        try await self.contract.api.v1.idps.credentials.csrs.lifecycle.publish(idpId: self.idpId, idpCsrId: self.idpCsrId, request)
    }

    public func x509CaCert(_ request: [Byte]) async throws(Okta.Failure) -> Okta.IdPKeyCredential {
        try await self.contract.api.v1.idps.credentials.csrs.lifecycle.publish.x509CaCert(idpId: self.idpId, idpCsrId: self.idpCsrId, request)
    }

    public func pemFile(_ request: [Byte]) async throws(Okta.Failure) -> Okta.IdPKeyCredential {
        try await self.contract.api.v1.idps.credentials.csrs.lifecycle.publish.pemFile(idpId: self.idpId, idpCsrId: self.idpCsrId, request)
    }
}
