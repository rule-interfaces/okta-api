public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.PrivilegedAccess.Api.V1 {
    public struct OktaServiceAccountsStep: Sendable {
        package let contract: OktaContracts.API
        package let id: String
    }
}

extension Okta.Path.PrivilegedAccess.Api.V1 {
    public func oktaServiceAccounts(_ id: String) -> Okta.Path.PrivilegedAccess.Api.V1.OktaServiceAccountsStep { .init(contract: contract, id: id) }
}

extension Okta.Path.PrivilegedAccess.Api.V1.OktaServiceAccountsStep {
    public func get() async throws(Okta.Failure) -> Okta.OktaManagedUserAccountResponse { try await self.contract.privilegedAccess.api.v1.oktaServiceAccounts.get(id: self.id) }

    public func update(
        description: String? = nil,
        name: String? = nil,
        ownerGroupIds: [String]? = nil,
        ownerUserIds: [String]? = nil
    ) async throws(Okta.Failure) -> Okta.OktaManagedUserAccountResponse {
        try await self.contract.privilegedAccess.api.v1.oktaServiceAccounts.update(
            id: self.id,
            OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.Update(description: description, name: name, ownerGroupIds: ownerGroupIds, ownerUserIds: ownerUserIds)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.privilegedAccess.api.v1.oktaServiceAccounts.delete(id: self.id) }
}
