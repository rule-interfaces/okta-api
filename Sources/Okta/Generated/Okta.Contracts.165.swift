public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public struct ForgotPasswordRecoveryQuestion: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public var forgotPasswordRecoveryQuestion: Okta.Path.Api.V1.UsersStep.Credentials.ForgotPasswordRecoveryQuestion { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Credentials.ForgotPasswordRecoveryQuestion {
    public func callAsFunction(
        sendEmail: Bool? = nil,
        password: Okta.PasswordCredential? = nil,
        provider: Okta.AuthenticationProvider? = nil,
        recoveryQuestion: Okta.RecoveryQuestionCredential? = nil
    ) async throws(Okta.Failure) -> Okta.UserCredentials {
        try await self.contract.api.v1.users.credentials.forgotPasswordRecoveryQuestion(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunctionQuery(sendEmail: sendEmail),
            OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunction(password: password, provider: provider, recoveryQuestion: recoveryQuestion)
        )
    }
}
