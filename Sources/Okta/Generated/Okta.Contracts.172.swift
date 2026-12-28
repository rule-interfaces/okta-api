public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct Sessions: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var sessions: Okta.Path.Api.V1.UsersStep.Sessions { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Sessions {
    public func delete(oauthTokens: Bool? = nil, forgetDevices: Bool? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.users.sessions.delete(userId: self.userId, OktaContracts5.Api.V1.Users.Sessions.Request.DeleteQuery(oauthTokens: oauthTokens, forgetDevices: forgetDevices))
    }
}
