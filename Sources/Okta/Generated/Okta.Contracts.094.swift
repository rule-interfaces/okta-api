public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdpsStep.Credentials.Keys {
    public struct Active: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.Keys {
    public var active: Okta.Path.Api.V1.IdpsStep.Credentials.Keys.Active { .init(contract: contract, idpId: idpId) }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.Keys.Active {
    public func list() async throws(Okta.Failure) -> [Okta.IdPKeyCredential]? { try await self.contract.api.v1.idps.credentials.keys.active.list(idpId: self.idpId).body }

    public func listReply() async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Okta.IdPKeyCredential]?> {
        try await self.contract.api.v1.idps.credentials.keys.active.list(idpId: self.idpId)
    }
}
