public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public struct ForgotPassword: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public var forgotPassword: Okta.Path.Api.V1.UsersStep.Credentials.ForgotPassword { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Credentials.ForgotPassword {
    public func callAsFunction(sendEmail: Bool? = nil) async throws(Okta.Failure) -> Okta.ForgotPasswordResponse {
        try await self.contract.api.v1.users.credentials.forgotPassword(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Credentials.ForgotPassword.RequestValues.CallAsFunctionQuery(sendEmail: sendEmail)
        )
    }
}
