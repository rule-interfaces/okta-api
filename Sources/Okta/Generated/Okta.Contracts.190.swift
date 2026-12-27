public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct AuthenticatorEnrollmentsStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let enrollmentId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func authenticatorEnrollments(_ enrollmentId: String) -> Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollmentsStep { .init(contract: contract, userId: userId, enrollmentId: enrollmentId) }
}

extension Okta.Path.Api.V1.UsersStep.AuthenticatorEnrollmentsStep {
    public func get(discloseIdentifiers: [String]? = nil) async throws(Okta.Failure) -> Okta.AuthenticatorEnrollment {
        try await self.contract.api.v1.users.authenticatorEnrollments.get(
            userId: self.userId,
            enrollmentId: self.enrollmentId,
            OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request.GetUserIdEnrollmentIdQuery(discloseIdentifiers: discloseIdentifiers)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.users.authenticatorEnrollments.delete(userId: self.userId, enrollmentId: self.enrollmentId) }
}
