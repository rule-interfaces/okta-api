public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public struct ChangePassword: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Credentials {
    public var changePassword: Okta.Path.Api.V1.UsersStep.Credentials.ChangePassword { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Credentials.ChangePassword {
    public func callAsFunction(
        _ query: OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues.CallAsFunctionQuery,
        _ request: OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues.CallAsFunction
    ) async throws(Okta.Failure) -> Okta.UserCredentials {
        try await self.contract.api.v1.users.credentials.changePassword(userId: self.userId, query, request)
    }
}
