public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.WebauthnRegistration.Api.V1.UsersStep {
    public struct Enrollments: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1.UsersStep {
    public var enrollments: Okta.Path.WebauthnRegistration.Api.V1.UsersStep.Enrollments { .init(contract: contract, userId: userId) }
}

extension Okta.Path.WebauthnRegistration.Api.V1.UsersStep.Enrollments {
    public func list() async throws(Okta.Failure) -> [Okta.WebAuthnPreregistrationFactor] { try await self.contract.webauthnRegistration.api.v1.users.enrollments.list(userId: self.userId) }
}
