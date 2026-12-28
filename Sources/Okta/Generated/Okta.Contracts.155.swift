public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct AuthenticatorEnrollments: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var authenticatorEnrollments: Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments {
    public func get(discloseIdentifiers: [String]? = nil) async throws(Okta.Failure) -> Okta.AuthenticatorEnrollment {
        try await self.contract.api.v1.users.authenticatorEnrollments.get(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request.GetUserIdQuery(discloseIdentifiers: discloseIdentifiers)
        )
    }
}
