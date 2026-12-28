public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.GroupsStep {
    public struct Roles: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep {
    public var roles: Okta.Path.Api.V1.GroupsStep.Roles { .init(contract: contract, groupId: groupId) }
}

extension Okta.Path.Api.V1.GroupsStep.Roles {
    public func list(expand: String? = nil) async throws(Okta.Failure) -> [OktaContracts3.Api.V1.Groups.Roles.Reply.List] {
        try await self.contract.api.v1.groups.roles.list(groupId: self.groupId, OktaContracts3.Api.V1.Groups.Roles.Request.ListQuery(expand: expand))
    }

    public func create(
        _ query: OktaContracts3.Api.V1.Groups.Roles.Request.CreateQuery,
        _ request: OktaContracts3.Api.V1.Groups.Roles.Request.CreateBody
    ) async throws(Okta.Failure) -> OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply {
        try await self.contract.api.v1.groups.roles.create(groupId: self.groupId, query, request).body
    }

    public func createReply(
        _ query: OktaContracts3.Api.V1.Groups.Roles.Request.CreateQuery,
        _ request: OktaContracts3.Api.V1.Groups.Roles.Request.CreateBody
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply> {
        try await self.contract.api.v1.groups.roles.create(groupId: self.groupId, query, request)
    }
}
