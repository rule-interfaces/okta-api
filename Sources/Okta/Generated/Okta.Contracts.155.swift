public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types_1
public import Okta_Types_2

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
        strict: Bool? = nil,
        credentials: Okta.UserCredentials? = nil,
        profile: Okta.UserProfile? = nil,
        realmId: String? = nil,
        type: OktaContracts5.Api.V1.Users.Request.Update.TypeValue? = nil,
        ifMatch: String? = nil
    ) async throws(Okta.Failure) -> Okta.User {
        try await self.contract.api.v1.users.update(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Request.UpdateQuery(strict: strict),
            OktaContracts5.Api.V1.Users.Request.UpdateHeaders(ifMatch: ifMatch),
            OktaContracts5.Api.V1.Users.Request.Update(credentials: credentials, profile: profile, realmId: realmId, type: type)
        )
    }

    public func replace(
        strict: Bool? = nil,
        credentials: Okta.UserCredentials? = nil,
        profile: Okta.UserProfile? = nil,
        realmId: String? = nil,
        type: OktaContracts5.Api.V1.Users.Request.Replace.TypeValue? = nil,
        ifMatch: String? = nil
    ) async throws(Okta.Failure) -> Okta.User {
        try await self.contract.api.v1.users.replace(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Request.ReplaceQuery(strict: strict),
            OktaContracts5.Api.V1.Users.Request.ReplaceHeaders(ifMatch: ifMatch),
            OktaContracts5.Api.V1.Users.Request.Replace(credentials: credentials, profile: profile, realmId: realmId, type: type)
        )
    }

    public func delete(sendEmail: Bool? = nil, prefer: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.users.delete(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Request.DeleteQuery(sendEmail: sendEmail),
            OktaContracts5.Api.V1.Users.Request.DeleteHeaders(prefer: prefer)
        )
    }

    public func getReply(expand: String? = nil) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts5.Api.V1.Users.Reply.GetHeaders, Okta.UserGetSingleton> {
        try await self.contract.api.v1.users.get(userId: self.userId, OktaContracts5.Api.V1.Users.Request.GetQuery(expand: expand))
    }
}
