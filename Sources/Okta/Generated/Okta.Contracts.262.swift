public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public var activate: Okta.Path.WebauthnRegistration.Api.V1.Activate { .init(contract: contract) }
}

extension Okta.Path.WebauthnRegistration.Api.V1.Activate {
    public func callAsFunction(
        credResponses: [Okta.WebAuthnCredResponse]? = nil,
        fulfillmentProvider: String? = nil,
        pinResponseJwe: String? = nil,
        serial: String? = nil,
        userId: String? = nil,
        version: String? = nil,
        yubicoSigningJwks: [Okta.ECKeyJWK]? = nil
    ) async throws(Okta.Failure) -> Okta.EnrollmentActivationResponse {
        try await self.contract.webauthnRegistration.api.v1.activate(
            OktaContracts.API.WebauthnRegistration.Api.V1.Activate.RequestValues.CallAsFunction(
                credResponses: credResponses,
                fulfillmentProvider: fulfillmentProvider,
                pinResponseJwe: pinResponseJwe,
                serial: serial,
                userId: userId,
                version: version,
                yubicoSigningJwks: yubicoSigningJwks
            )
        )
    }
}
