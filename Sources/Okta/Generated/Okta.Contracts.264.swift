public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public struct Enroll: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public var enroll: Okta.Path.WebauthnRegistration.Api.V1.Enroll { .init(contract: contract) }
}

extension Okta.Path.WebauthnRegistration.Api.V1.Enroll {
    public func callAsFunction(
        enrollmentRpIds: [String]? = nil,
        fulfillmentProvider: String? = nil,
        userId: String? = nil,
        yubicoTransportKeyJwk: Okta.ECKeyJWK? = nil
    ) async throws(Okta.Failure) -> Okta.EnrollmentInitializationResponse {
        try await self.contract.webauthnRegistration.api.v1.enroll(
            OktaContracts.API.WebauthnRegistration.Api.V1.Enroll.RequestValues.CallAsFunction(
                enrollmentRpIds: enrollmentRpIds,
                fulfillmentProvider: fulfillmentProvider,
                userId: userId,
                yubicoTransportKeyJwk: yubicoTransportKeyJwk
            )
        )
    }
}
