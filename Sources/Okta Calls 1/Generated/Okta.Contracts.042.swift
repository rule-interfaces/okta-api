import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts.API.WebauthnRegistration.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enroll: Enroll.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts.API.WebauthnRegistration.Api.V1.Enroll.RequestValues.CallAsFunction) async throws(Okta.Failure) -> Okta.EnrollmentInitializationResponse
        }
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Enroll: HTTP.Interface {}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Enroll.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webauthn-registration/api/v1/enroll"
        HTTP.Body.json(OktaContracts.API.WebauthnRegistration.Api.V1.Enroll.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Enroll {
    public enum RequestValues {}
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Enroll.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("enrollmentRpIds")
        public var enrollmentRpIds: [String]?
        @Named("fulfillmentProvider")
        public var fulfillmentProvider: String?
        @Named("userId")
        public var userId: String?
        @Named("yubicoTransportKeyJWK")
        public var yubicoTransportKeyJwk: Okta.ECKeyJWK?

        public init(enrollmentRpIds: [String]? = nil, fulfillmentProvider: String? = nil, userId: String? = nil, yubicoTransportKeyJwk: Okta.ECKeyJWK? = nil) {
            self.enrollmentRpIds = enrollmentRpIds
            self.fulfillmentProvider = fulfillmentProvider
            self.userId = userId
            self.yubicoTransportKeyJwk = yubicoTransportKeyJwk
        }
    }
}
