public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments {
    public struct Tac: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments {
    public var tac: Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments.Tac { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments.Tac {
    public func create(authenticatorId: String, profile: Okta.AuthenticatorProfileTacRequest? = nil) async throws(Okta.Failure) -> Okta.TacAuthenticatorEnrollment {
        try await self.contract.api.v1.users.authenticatorEnrollments.tac.create(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac.Request.Create(authenticatorId: authenticatorId, profile: profile)
        )
    }
}
