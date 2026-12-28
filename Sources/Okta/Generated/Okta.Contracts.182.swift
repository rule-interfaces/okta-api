public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct ExpirePasswordWithTempPassword: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var expirePasswordWithTempPassword: Okta.Path.Api.V1.UsersStep.Lifecycle.ExpirePasswordWithTempPassword { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.ExpirePasswordWithTempPassword {
    public func callAsFunction(revokeSessions: Bool? = nil) async throws(Okta.Failure) -> Okta.TempPassword2 {
        try await self.contract.api.v1.users.lifecycle.expirePasswordWithTempPassword(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword.RequestValues.CallAsFunctionQuery(revokeSessions: revokeSessions)
        )
    }
}
