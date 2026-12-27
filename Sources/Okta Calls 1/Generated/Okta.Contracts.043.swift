import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts.API.WebauthnRegistration.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InitiateFulfillmentRequest: InitiateFulfillmentRequest.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest.RequestValues.CallAsFunction) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest: HTTP.Interface {}

extension OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webauthn-registration/api/v1/initiate-fulfillment-request"
        HTTP.Body.json(OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest {
    public enum RequestValues {}
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentData")
        public var fulfillmentData: [Okta.FulfillmentDataOrderDetails]?
        @Named("fulfillmentProvider")
        public var fulfillmentProvider: String?
        @Named("userId")
        public var userId: String?

        public init(fulfillmentData: [Okta.FulfillmentDataOrderDetails]? = nil, fulfillmentProvider: String? = nil, userId: String? = nil) {
            self.fulfillmentData = fulfillmentData
            self.fulfillmentProvider = fulfillmentProvider
            self.userId = userId
        }
    }
}
