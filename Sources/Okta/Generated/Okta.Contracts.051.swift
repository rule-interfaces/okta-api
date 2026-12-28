public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.DirectoriesStep.GroupsStep {
    public struct Query: Sendable {
        package let contract: OktaContracts.API
        package let appInstanceId: String
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.DirectoriesStep.GroupsStep {
    public var query: Okta.Path.Api.V1.DirectoriesStep.GroupsStep.Query { .init(contract: contract, appInstanceId: appInstanceId, groupId: groupId) }
}

extension Okta.Path.Api.V1.DirectoriesStep.GroupsStep.Query {
    public func create(attributes: [String]) async throws(Okta.Failure) -> Okta.GroupQueryResponse {
        try await self.contract.api.v1.directories.groups.query.create(
            appInstanceId: self.appInstanceId,
            groupId: self.groupId,
            OktaContracts3.Api.V1.Directories.Groups.Query.Request.Create(attributes: attributes)
        )
    }
}
