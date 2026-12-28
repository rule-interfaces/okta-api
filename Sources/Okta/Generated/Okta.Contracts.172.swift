public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct Roles: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var roles: Okta.Path.Api.V1.UsersStep.Roles { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Roles {
    public func list(expand: String? = nil) async throws(Okta.Failure) -> [OktaContracts5.Api.V1.Users.Roles.Reply.List] {
        try await self.contract.api.v1.users.roles.list(userId: self.userId, OktaContracts5.Api.V1.Users.Roles.Request.ListQuery(expand: expand))
    }

    public func create(
        _ query: OktaContracts5.Api.V1.Users.Roles.Request.CreateQuery,
        _ request: OktaContracts5.Api.V1.Users.Roles.Request.CreateBody
    ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Roles.Reply.Create {
        try await self.contract.api.v1.users.roles.create(userId: self.userId, query, request)
    }
}
