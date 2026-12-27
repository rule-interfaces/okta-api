public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct UsersStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1 {
    public func users(_ userId: String) -> Okta.Path.Api.V1.UsersStep { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.UserGetSingleton {
        try await self.contract.api.v1.users.get(userId: self.userId, OktaContracts5.Api.V1.Users.Request.GetQuery(expand: expand)).body
    }

    public func update(
        _ query: OktaContracts5.Api.V1.Users.Request.UpdateQuery,
        _ headers: OktaContracts5.Api.V1.Users.Request.UpdateHeaders,
        _ request: OktaContracts5.Api.V1.Users.Request.Update
    ) async throws(Okta.Failure) -> Okta.User {
        try await self.contract.api.v1.users.update(userId: self.userId, query, headers, request)
    }

    public func replace(
        _ query: OktaContracts5.Api.V1.Users.Request.ReplaceQuery,
        _ headers: OktaContracts5.Api.V1.Users.Request.ReplaceHeaders,
        _ request: OktaContracts5.Api.V1.Users.Request.Replace
    ) async throws(Okta.Failure) -> Okta.User {
        try await self.contract.api.v1.users.replace(userId: self.userId, query, headers, request)
    }

    public func delete(_ query: OktaContracts5.Api.V1.Users.Request.DeleteQuery, _ headers: OktaContracts5.Api.V1.Users.Request.DeleteHeaders) async throws(Okta.Failure) {
        try await self.contract.api.v1.users.delete(userId: self.userId, query, headers)
    }

    public func getReply(expand: String? = nil) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts5.Api.V1.Users.Reply.GetHeaders, Okta.UserGetSingleton> {
        try await self.contract.api.v1.users.get(userId: self.userId, OktaContracts5.Api.V1.Users.Request.GetQuery(expand: expand))
    }
}
