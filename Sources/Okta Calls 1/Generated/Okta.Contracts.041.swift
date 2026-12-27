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
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts.API.WebauthnRegistration.Api.V1.Activate.RequestValues.CallAsFunction) async throws(Okta.Failure) -> Okta.EnrollmentActivationResponse
        }
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Activate: HTTP.Interface {}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Activate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webauthn-registration/api/v1/activate"
        HTTP.Body.json(OktaContracts.API.WebauthnRegistration.Api.V1.Activate.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Activate {
    public enum RequestValues {}
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Activate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("credResponses")
        public var credResponses: [Okta.WebAuthnCredResponse]?
        @Named("fulfillmentProvider")
        public var fulfillmentProvider: String?
        @Named("pinResponseJwe")
        public var pinResponseJwe: String?
        public var serial: String?
        @Named("userId")
        public var userId: String?
        public var version: String?
        @Named("yubicoSigningJwks")
        public var yubicoSigningJwks: [Okta.ECKeyJWK]?

        public init(
            credResponses: [Okta.WebAuthnCredResponse]? = nil,
            fulfillmentProvider: String? = nil,
            pinResponseJwe: String? = nil,
            serial: String? = nil,
            userId: String? = nil,
            version: String? = nil,
            yubicoSigningJwks: [Okta.ECKeyJWK]? = nil
        ) {
            self.credResponses = credResponses
            self.fulfillmentProvider = fulfillmentProvider
            self.pinResponseJwe = pinResponseJwe
            self.serial = serial
            self.userId = userId
            self.version = version
            self.yubicoSigningJwks = yubicoSigningJwks
        }
    }
}
