public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts.API.WebauthnRegistration.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enrollments: Enrollments.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Okta.Failure) -> [Okta.WebAuthnPreregistrationFactor]
            func delete(userId: String, authenticatorEnrollmentId: String) async throws(Okta.Failure)
            func markError(userId: String, authenticatorEnrollmentId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments: HTTP.Interface {}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webauthn-registration/api/v1/users"
        \.userId
        "enrollments"
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "webauthn-registration/api/v1/users"
        \.userId
        "enrollments"
        \.authenticatorEnrollmentId
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.MarkError: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webauthn-registration/api/v1/users"
        \.userId
        "enrollments"
        \.authenticatorEnrollmentId
        "mark-error"
    }
}
