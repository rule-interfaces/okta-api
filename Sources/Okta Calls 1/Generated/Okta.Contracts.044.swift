import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts.API.WebauthnRegistration.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendPin: SendPin.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts.API.WebauthnRegistration.Api.V1.SendPin.RequestValues.CallAsFunction) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.SendPin: HTTP.Interface {}

extension OktaContracts.API.WebauthnRegistration.Api.V1.SendPin.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webauthn-registration/api/v1/send-pin"
        HTTP.Body.json(OktaContracts.API.WebauthnRegistration.Api.V1.SendPin.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.SendPin {
    public enum RequestValues {}
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.SendPin.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorEnrollmentId")
        public var authenticatorEnrollmentId: String?
        @Named("fulfillmentProvider")
        public var fulfillmentProvider: String?
        @Named("userId")
        public var userId: String?

        public init(authenticatorEnrollmentId: String? = nil, fulfillmentProvider: String? = nil, userId: String? = nil) {
            self.authenticatorEnrollmentId = authenticatorEnrollmentId
            self.fulfillmentProvider = fulfillmentProvider
            self.userId = userId
        }
    }
}
