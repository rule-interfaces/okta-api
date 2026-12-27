import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Iam.Assignees {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam.Assignees {
    public var users: Okta.Path.Api.V1.Iam.Assignees.Users { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Iam.Assignees.Users {
    public func get(after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> Okta.RoleAssignedUsers {
        try await self.contract.api.v1.iam.assignees.users.get(OktaContracts3.Api.V1.Iam.Assignees.Users.Request.GetQuery(after: after, limit: limit))
    }
}
