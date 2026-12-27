public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments {
    public struct Phone: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments {
    public var phone: Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments.Phone { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollments.Phone {
    public func create(authenticatorId: String, profile: Okta.AuthenticatorProfile) async throws(Okta.Failure) -> Okta.AuthenticatorEnrollment {
        try await self.contract.api.v1.users.authenticatorEnrollments.phone.create(
            userId: self.userId,
            OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone.Request.Create(authenticatorId: authenticatorId, profile: profile)
        )
    }
}
