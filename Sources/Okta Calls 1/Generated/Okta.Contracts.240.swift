public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.GroupPush {
    public struct MappingsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let mappingId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.GroupPush {
    public func mappings(_ mappingId: String) -> Okta.Path.Api.V1.AppsStep.GroupPush.MappingsStep { .init(contract: contract, appId: appId, mappingId: mappingId) }
}

extension Okta.Path.Api.V1.AppsStep.GroupPush.MappingsStep {
    public func get() async throws(Okta.Failure) -> Okta.GroupPushMapping { try await self.contract.api.v1.apps.groupPush.mappings.get(appId: self.appId, mappingId: self.mappingId) }

    public func update(status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update.Status) async throws(Okta.Failure) -> Okta.GroupPushMapping {
        try await self.contract.api.v1.apps.groupPush.mappings.update(appId: self.appId, mappingId: self.mappingId, OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update(status: status))
    }

    public func delete(deleteTargetGroup: Bool) async throws(Okta.Failure) {
        try await self.contract.api.v1.apps.groupPush.mappings.delete(
            appId: self.appId,
            mappingId: self.mappingId,
            OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.DeleteQuery(deleteTargetGroup: deleteTargetGroup)
        )
    }
}
