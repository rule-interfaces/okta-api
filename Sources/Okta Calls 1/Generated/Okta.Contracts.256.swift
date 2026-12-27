public import Coder
public import IETF_RFC_3339
public import JSON
public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct GroupsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func groups(_ groupId: String) -> Okta.Path.Api.V1.AppsStep.GroupsStep { .init(contract: contract, appId: appId, groupId: groupId) }
}

extension Okta.Path.Api.V1.AppsStep.GroupsStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.ApplicationGroupAssignment {
        try await self.contract.api.v1.apps.groups.get(appId: self.appId, groupId: self.groupId, OktaContracts1.Api.V1.Apps.Groups.Request.GetQuery(expand: expand))
    }

    public func replace(
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        priority: Int64? = nil,
        profile: JSON? = nil,
        embedded: [String: JSON]? = nil,
        links: OktaContracts1.Api.V1.Apps.Groups.Request.Replace.Links? = nil
    ) async throws(Okta.Failure) -> Okta.ApplicationGroupAssignment {
        try await self.contract.api.v1.apps.groups.replace(
            appId: self.appId,
            groupId: self.groupId,
            OktaContracts1.Api.V1.Apps.Groups.Request.Replace(id: id, lastUpdated: lastUpdated, priority: priority, profile: profile, embedded: embedded, links: links)
        )
    }

    public func update(_ request: [Okta.JsonPatchOperation]) async throws(Okta.Failure) -> Okta.ApplicationGroupAssignment {
        try await self.contract.api.v1.apps.groups.update(appId: self.appId, groupId: self.groupId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.groups.delete(appId: self.appId, groupId: self.groupId) }
}
