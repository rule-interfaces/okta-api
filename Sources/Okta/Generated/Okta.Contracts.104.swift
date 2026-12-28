public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.IdpsStep {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep {
    public var users: Okta.Path.Api.V1.IdpsStep.Users { .init(contract: contract, idpId: idpId) }
}

extension Okta.Path.Api.V1.IdpsStep.Users {
    public func list(q: String? = nil, after: String? = nil, limit: Int64? = nil, expand: String? = nil) async throws(Okta.Failure) -> [Okta.IdentityProviderApplicationUser] {
        try await self.contract.api.v1.idps.users.list(idpId: self.idpId, OktaContracts4.Api.V1.Idps.Users.Request.ListQuery(q: q, after: after, limit: limit, expand: expand))
    }
}
