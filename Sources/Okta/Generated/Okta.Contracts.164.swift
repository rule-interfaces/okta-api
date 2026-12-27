public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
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
        _ query: OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunctionQuery,
        _ request: OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunction
    ) async throws(Okta.Failure) -> Okta.UserCredentials {
        try await self.contract.api.v1.users.credentials.forgotPasswordRecoveryQuestion(userId: self.userId, query, request)
    }
}
