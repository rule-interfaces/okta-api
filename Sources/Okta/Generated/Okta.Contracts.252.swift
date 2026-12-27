public import Coder
public import IETF_RFC_3339
public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.PrivilegedAccess.Api.V1 {
    public struct ServiceAccounts: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.PrivilegedAccess.Api.V1 {
    public var serviceAccounts: Okta.Path.PrivilegedAccess.Api.V1.ServiceAccounts { .init(contract: contract) }
}

extension Okta.Path.PrivilegedAccess.Api.V1.ServiceAccounts {
    public func list(limit: Int64? = nil, after: String? = nil, match: String? = nil) async throws(Okta.Failure) -> [Okta.AppServiceAccount] {
        try await self.contract.privilegedAccess.api.v1.serviceAccounts.list(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.ListQuery(limit: limit, after: after, match: match))
    }

    public func create(
        containerOrn: String,
        name: String,
        password: String,
        username: String,
        containerGlobalName: String? = nil,
        containerInstanceName: String? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ownerGroupIds: [String]? = nil,
        ownerUserIds: [String]? = nil,
        status: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.Status? = nil,
        statusDetail: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.StatusDetail? = nil
    ) async throws(Okta.Failure) -> Okta.AppServiceAccount {
        try await self.contract.privilegedAccess.api.v1.serviceAccounts.create(
            OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create(
                containerOrn: containerOrn,
                name: name,
                password: password,
                username: username,
                containerGlobalName: containerGlobalName,
                containerInstanceName: containerInstanceName,
                created: created,
                description: description,
                id: id,
                lastUpdated: lastUpdated,
                ownerGroupIds: ownerGroupIds,
                ownerUserIds: ownerUserIds,
                status: status,
                statusDetail: statusDetail
            )
        )
    }
}
