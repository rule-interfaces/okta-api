public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct ResetPassword: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var resetPassword: Okta.Path.Api.V1.UsersStep.Lifecycle.ResetPassword { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.ResetPassword {
    public func callAsFunction(sendEmail: Bool, revokeSessions: Bool? = nil) async throws(Okta.Failure) -> Okta.ResetPasswordToken {
        try await self.contract.api.v1.users.lifecycle.resetPassword(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword.RequestValues.CallAsFunctionQuery(sendEmail: sendEmail, revokeSessions: revokeSessions)
        )
    }
}
