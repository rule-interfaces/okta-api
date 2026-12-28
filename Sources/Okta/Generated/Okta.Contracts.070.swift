public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.GroupsStep {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep {
    public var users: Okta.Path.Api.V1.GroupsStep.Users { .init(contract: contract, groupId: groupId) }
}

extension Okta.Path.Api.V1.GroupsStep.Users {
    public func list(after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [Okta.User] {
        try await self.contract.api.v1.groups.users.list(groupId: self.groupId, OktaContracts3.Api.V1.Groups.Users.Request.ListQuery(after: after, limit: limit))
    }
}
