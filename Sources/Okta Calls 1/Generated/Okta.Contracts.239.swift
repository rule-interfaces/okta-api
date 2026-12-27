public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep.GroupPush {
    public struct Mappings: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.GroupPush {
    public var mappings: Okta.Path.Api.V1.AppsStep.GroupPush.Mappings { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.GroupPush.Mappings {
    public func list(
        after: String? = nil,
        limit: Int32? = nil,
        lastUpdated: String? = nil,
        sourceGroupId: String? = nil,
        status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery.Status? = nil
    ) async throws(Okta.Failure) -> [Okta.GroupPushMapping] {
        try await self.contract.api.v1.apps.groupPush.mappings.list(
            appId: self.appId,
            OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery(after: after, limit: limit, lastUpdated: lastUpdated, sourceGroupId: sourceGroupId, status: status)
        )
    }

    public func create(
        sourceGroupId: String,
        appConfig: Okta.AppConfigActiveDirectory? = nil,
        status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create.Status? = nil,
        targetGroupId: String? = nil,
        targetGroupName: String? = nil
    ) async throws(Okta.Failure) -> Okta.GroupPushMapping {
        try await self.contract.api.v1.apps.groupPush.mappings.create(
            appId: self.appId,
            OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create(
                sourceGroupId: sourceGroupId,
                appConfig: appConfig,
                status: status,
                targetGroupId: targetGroupId,
                targetGroupName: targetGroupName
            )
        )
    }
}
