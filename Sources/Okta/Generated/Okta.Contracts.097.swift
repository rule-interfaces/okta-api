public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public struct KeysStep: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
        package let kid: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public func keys(_ kid: String) -> Okta.Path.Api.V1.IdpsStep.Credentials.KeysStep { .init(contract: contract, idpId: idpId, kid: kid) }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.KeysStep {
    public func get() async throws(Okta.Failure) -> Okta.IdPKeyCredential { try await self.contract.api.v1.idps.credentials.keys.get(idpId: self.idpId, kid: self.kid) }

    public func clone(targetIdpId: String) async throws(Okta.Failure) -> Okta.IdPKeyCredential {
        try await self.contract.api.v1.idps.credentials.keys.clone(idpId: self.idpId, kid: self.kid, OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.CloneQuery(targetIdpId: targetIdpId))
    }
}
