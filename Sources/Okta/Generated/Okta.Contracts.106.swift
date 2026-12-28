public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.IdpsStep {
    public struct UsersStep: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
        package let userId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep {
    public func users(_ userId: String) -> Okta.Path.Api.V1.IdpsStep.UsersStep { .init(contract: contract, idpId: idpId, userId: userId) }
}

extension Okta.Path.Api.V1.IdpsStep.UsersStep {
    public func get() async throws(Okta.Failure) -> Okta.IdentityProviderApplicationUser { try await self.contract.api.v1.idps.users.get(idpId: self.idpId, userId: self.userId) }

    public func update(externalId: String? = nil) async throws(Okta.Failure) -> Okta.IdentityProviderApplicationUser {
        try await self.contract.api.v1.idps.users.update(idpId: self.idpId, userId: self.userId, OktaContracts4.Api.V1.Idps.Users.Request.Update(externalId: externalId))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.idps.users.delete(idpId: self.idpId, userId: self.userId) }
}
