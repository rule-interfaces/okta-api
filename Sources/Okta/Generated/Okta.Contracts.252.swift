public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.PrivilegedAccess.Api.V1 {
    public struct OktaServiceAccounts: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.PrivilegedAccess.Api.V1 {
    public var oktaServiceAccounts: Okta.Path.PrivilegedAccess.Api.V1.OktaServiceAccounts { .init(contract: contract) }
}

extension Okta.Path.PrivilegedAccess.Api.V1.OktaServiceAccounts {
    public func list(limit: Int64? = nil, after: String? = nil, match: String? = nil) async throws(Okta.Failure) -> [Okta.OktaManagedUserAccountResponse] {
        try await self.contract.privilegedAccess.api.v1.oktaServiceAccounts.list(
            OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.ListQuery(limit: limit, after: after, match: match)
        )
    }

    public func create(
        name: String,
        oktaUserId: String,
        description: String? = nil,
        ownerGroupIds: [String]? = nil,
        ownerUserIds: [String]? = nil
    ) async throws(Okta.Failure) -> Okta.OktaManagedUserAccountResponse {
        try await self.contract.privilegedAccess.api.v1.oktaServiceAccounts.create(
            OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Request.Create(
                name: name,
                oktaUserId: oktaUserId,
                description: description,
                ownerGroupIds: ownerGroupIds,
                ownerUserIds: ownerUserIds
            )
        )
    }
}
