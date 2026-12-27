public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public struct SessionsStep: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
        package let sessionId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public func sessions(_ sessionId: String) -> Okta.Path.Api.V1.IdentitySourcesStep.SessionsStep { .init(contract: contract, identitySourceId: identitySourceId, sessionId: sessionId) }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.SessionsStep {
    public func get() async throws(Okta.Failure) -> Okta.IdentitySourceSession {
        try await self.contract.api.v1.identitySources.sessions.get(identitySourceId: self.identitySourceId, sessionId: self.sessionId)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.identitySources.sessions.delete(identitySourceId: self.identitySourceId, sessionId: self.sessionId) }

    public func bulkDelete(entityType: String? = nil, profiles: [Okta.IdentitySourceUserProfileForDelete]? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.sessions.bulkDelete(
            identitySourceId: self.identitySourceId,
            sessionId: self.sessionId,
            OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkDelete(entityType: entityType, profiles: profiles)
        )
    }

    public func bulkGroupMembershipsDelete(memberships: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsDelete.Memberships]? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.sessions.bulkGroupMembershipsDelete(
            identitySourceId: self.identitySourceId,
            sessionId: self.sessionId,
            OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsDelete(memberships: memberships)
        )
    }

    public func bulkGroupMembershipsUpsert(memberships: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsUpsert.Memberships]? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.sessions.bulkGroupMembershipsUpsert(
            identitySourceId: self.identitySourceId,
            sessionId: self.sessionId,
            OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsUpsert(memberships: memberships)
        )
    }

    public func bulkGroupsDelete(externalIds: [String]? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.sessions.bulkGroupsDelete(
            identitySourceId: self.identitySourceId,
            sessionId: self.sessionId,
            OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsDelete(externalIds: externalIds)
        )
    }

    public func bulkGroupsUpsert(profiles: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsUpsert.Profiles]? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.sessions.bulkGroupsUpsert(
            identitySourceId: self.identitySourceId,
            sessionId: self.sessionId,
            OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsUpsert(profiles: profiles)
        )
    }

    public func bulkUpsert(entityType: String? = nil, profiles: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkUpsert.Profiles]? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.sessions.bulkUpsert(
            identitySourceId: self.identitySourceId,
            sessionId: self.sessionId,
            OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkUpsert(entityType: entityType, profiles: profiles)
        )
    }

    public func startImport() async throws(Okta.Failure) -> Okta.IdentitySourceSession {
        try await self.contract.api.v1.identitySources.sessions.startImport(identitySourceId: self.identitySourceId, sessionId: self.sessionId)
    }
}
