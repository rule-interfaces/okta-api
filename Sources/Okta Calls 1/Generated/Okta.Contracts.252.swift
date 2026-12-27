public import Coder
public import IETF_RFC_3339
public import JSON
public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var users: Okta.Path.Api.V1.AppsStep.Users { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Users {
    public func list(after: String? = nil, limit: Int32? = nil, q: String? = nil, expand: String? = nil) async throws(Okta.Failure) -> [Okta.AppUser] {
        try await self.contract.api.v1.apps.users.list(appId: self.appId, OktaContracts1.Api.V1.Apps.Users.Request.ListQuery(after: after, limit: limit, q: q, expand: expand))
    }

    public func create(
        id: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        credentials: Okta.AppUserCredentials? = nil,
        externalId: String? = nil,
        lastSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        profile: JSON? = nil,
        scope: OktaContracts1.Api.V1.Apps.Users.Request.Create.Scope? = nil,
        status: OktaContracts1.Api.V1.Apps.Users.Request.Create.Status? = nil,
        statusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        syncState: OktaContracts1.Api.V1.Apps.Users.Request.Create.SyncState? = nil,
        embedded: [String: JSON]? = nil,
        links: Okta.LinksAppAndUser? = nil
    ) async throws(Okta.Failure) -> Okta.AppUser {
        try await self.contract.api.v1.apps.users.create(
            appId: self.appId,
            OktaContracts1.Api.V1.Apps.Users.Request.Create(
                id: id,
                created: created,
                credentials: credentials,
                externalId: externalId,
                lastSync: lastSync,
                lastUpdated: lastUpdated,
                passwordChanged: passwordChanged,
                profile: profile,
                scope: scope,
                status: status,
                statusChanged: statusChanged,
                syncState: syncState,
                embedded: embedded,
                links: links
            )
        )
    }
}
