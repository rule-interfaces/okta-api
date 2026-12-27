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
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Phone: Phone.Interface, Sendable {
        public protocol Interface {
            func create(userId: String, _ request: OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone.Request.Create) async throws(Okta.Failure) -> Okta.AuthenticatorEnrollment
        }
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "authenticator-enrollments/phone"
        HTTP.Body.json(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorId")
        public var authenticatorId: String
        public var profile: Okta.AuthenticatorProfile

        public init(authenticatorId: String, profile: Okta.AuthenticatorProfile) {
            self.authenticatorId = authenticatorId
            self.profile = profile
        }
    }
}
