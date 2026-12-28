public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct Factors: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var factors: Okta.Path.Api.V1.UsersStep.Factors { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Factors {
    public func list() async throws(Okta.Failure) -> [OktaContracts5.Api.V1.Users.Factors.Reply.List] { try await self.contract.api.v1.users.factors.list(userId: self.userId) }

    public func create(
        _ query: OktaContracts5.Api.V1.Users.Factors.Request.CreateQuery,
        _ headers: OktaContracts5.Api.V1.Users.Factors.Request.CreateHeaders,
        _ request: OktaContracts5.Api.V1.Users.Factors.Request.CreateBody
    ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Reply.Create {
        try await self.contract.api.v1.users.factors.create(userId: self.userId, query, headers, request)
    }
}
