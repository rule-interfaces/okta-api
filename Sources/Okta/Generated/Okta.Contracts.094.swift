public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public struct Keys: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials {
    public var keys: Okta.Path.Api.V1.IdpsStep.Credentials.Keys { .init(contract: contract, idpId: idpId) }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.Keys {
    public func list() async throws(Okta.Failure) -> [Okta.IdPKeyCredential] { try await self.contract.api.v1.idps.credentials.keys.list(idpId: self.idpId) }
}
