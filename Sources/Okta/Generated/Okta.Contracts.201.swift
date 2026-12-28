public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct GrantsStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let grantId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func grants(_ grantId: String) -> Okta.Path.Api.V1.UsersStep.GrantsStep { .init(contract: contract, userId: userId, grantId: grantId) }
}

extension Okta.Path.Api.V1.UsersStep.GrantsStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.OAuth2ScopeConsentGrant {
        try await self.contract.api.v1.users.grants.get(userId: self.userId, grantId: self.grantId, OktaContracts5.Api.V1.Users.Grants.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.users.grants.delete(userId: self.userId, grantId: self.grantId) }
}
