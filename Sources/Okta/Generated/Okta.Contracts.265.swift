public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public struct SendPin: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public var sendPin: Okta.Path.WebauthnRegistration.Api.V1.SendPin { .init(contract: contract) }
}

extension Okta.Path.WebauthnRegistration.Api.V1.SendPin {
    public func callAsFunction(authenticatorEnrollmentId: String? = nil, fulfillmentProvider: String? = nil, userId: String? = nil) async throws(Okta.Failure) {
        try await self.contract.webauthnRegistration.api.v1.sendPin(
            OktaContracts.API.WebauthnRegistration.Api.V1.SendPin.RequestValues.CallAsFunction(
                authenticatorEnrollmentId: authenticatorEnrollmentId,
                fulfillmentProvider: fulfillmentProvider,
                userId: userId
            )
        )
    }
}
