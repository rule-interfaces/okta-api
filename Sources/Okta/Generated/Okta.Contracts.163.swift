public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public struct ChangeRecoveryQuestion: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public var changeRecoveryQuestion: Okta.Path.Api.V1.UsersStep.Credentials.ChangeRecoveryQuestion { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Credentials.ChangeRecoveryQuestion {
    public func callAsFunction(
        password: Okta.PasswordCredential? = nil,
        provider: Okta.AuthenticationProvider? = nil,
        recoveryQuestion: Okta.RecoveryQuestionCredential? = nil
    ) async throws(Okta.Failure) -> Okta.UserCredentials {
        try await self.contract.api.v1.users.credentials.changeRecoveryQuestion(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion.RequestValues.CallAsFunction(password: password, provider: provider, recoveryQuestion: recoveryQuestion)
        )
    }
}
