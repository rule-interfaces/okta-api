public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.DirectoriesStep.GroupsStep {
    public struct QueryStep: Sendable {
        package let contract: OktaContracts.API
        package let appInstanceId: String
        package let groupId: String
        package let resultId: String
    }
}

extension Okta.Path.Api.V1.DirectoriesStep.GroupsStep {
    public func query(_ resultId: String) -> Okta.Path.Api.V1.DirectoriesStep.GroupsStep.QueryStep { .init(contract: contract, appInstanceId: appInstanceId, groupId: groupId, resultId: resultId) }
}

extension Okta.Path.Api.V1.DirectoriesStep.GroupsStep.QueryStep {
    public func get() async throws(Okta.Failure) -> OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply {
        try await self.contract.api.v1.directories.groups.query.get(appInstanceId: self.appInstanceId, groupId: self.groupId, resultId: self.resultId).body
    }

    public func getReply() async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply> {
        try await self.contract.api.v1.directories.groups.query.get(appInstanceId: self.appInstanceId, groupId: self.groupId, resultId: self.resultId)
    }
}
