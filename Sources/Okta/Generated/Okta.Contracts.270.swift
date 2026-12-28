public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.WebauthnRegistration.Api.V1.UsersStep {
    public struct EnrollmentsStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let authenticatorEnrollmentId: String
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1.UsersStep {
    public func enrollments(_ authenticatorEnrollmentId: String) -> Okta.Path.WebauthnRegistration.Api.V1.UsersStep.EnrollmentsStep {
        .init(contract: contract, userId: userId, authenticatorEnrollmentId: authenticatorEnrollmentId)
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1.UsersStep.EnrollmentsStep {
    public func delete() async throws(Okta.Failure) {
        try await self.contract.webauthnRegistration.api.v1.users.enrollments.delete(userId: self.userId, authenticatorEnrollmentId: self.authenticatorEnrollmentId)
    }

    public func markError() async throws(Okta.Failure) {
        try await self.contract.webauthnRegistration.api.v1.users.enrollments.markError(userId: self.userId, authenticatorEnrollmentId: self.authenticatorEnrollmentId)
    }
}
