public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.GroupsStep {
    public struct Apps: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep {
    public var apps: Okta.Path.Api.V1.GroupsStep.Apps { .init(contract: contract, groupId: groupId) }
}

extension Okta.Path.Api.V1.GroupsStep.Apps {
    public func list(after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [OktaContracts3.Api.V1.Groups.Apps.Reply.List] {
        try await self.contract.api.v1.groups.apps.list(groupId: self.groupId, OktaContracts3.Api.V1.Groups.Apps.Request.ListQuery(after: after, limit: limit))
    }
}
