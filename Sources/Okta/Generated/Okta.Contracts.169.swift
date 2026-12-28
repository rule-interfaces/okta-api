public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct Grants: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var grants: Okta.Path.Api.V1.UsersStep.Grants { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Grants {
    public func list(scopeId: String? = nil, expand: String? = nil, after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [Okta.OAuth2ScopeConsentGrant] {
        try await self.contract.api.v1.users.grants.list(userId: self.userId, OktaContracts5.Api.V1.Users.Grants.Request.ListQuery(scopeId: scopeId, expand: expand, after: after, limit: limit))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.users.grants.delete(userId: self.userId) }
}
