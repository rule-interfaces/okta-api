public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public struct InitiateFulfillmentRequest: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public var initiateFulfillmentRequest: Okta.Path.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest { .init(contract: contract) }
}

extension Okta.Path.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest {
    public func callAsFunction(fulfillmentData: [Okta.FulfillmentDataOrderDetails]? = nil, fulfillmentProvider: String? = nil, userId: String? = nil) async throws(Okta.Failure) {
        try await self.contract.webauthnRegistration.api.v1.initiateFulfillmentRequest(
            OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest.RequestValues.CallAsFunction(
                fulfillmentData: fulfillmentData,
                fulfillmentProvider: fulfillmentProvider,
                userId: userId
            )
        )
    }
}
