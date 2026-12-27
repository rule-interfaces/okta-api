import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct UsersStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let userId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func users(_ userId: String) -> Okta.Path.Api.V1.AppsStep.UsersStep { .init(contract: contract, appId: appId, userId: userId) }
}

extension Okta.Path.Api.V1.AppsStep.UsersStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.AppUser {
        try await self.contract.api.v1.apps.users.get(appId: self.appId, userId: self.userId, OktaContracts1.Api.V1.Apps.Users.Request.GetQuery(expand: expand))
    }

    public func update(_ request: Okta.AppUserUpdateRequest) async throws(Okta.Failure) -> Okta.AppUser {
        try await self.contract.api.v1.apps.users.update(appId: self.appId, userId: self.userId, request)
    }

    public func delete(sendEmail: Bool? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.apps.users.delete(appId: self.appId, userId: self.userId, OktaContracts1.Api.V1.Apps.Users.Request.DeleteQuery(sendEmail: sendEmail))
    }
}
