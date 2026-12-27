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

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tac: Tac.Interface, Sendable {
        public protocol Interface {
            func create(userId: String, _ request: OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac.Request.Create) async throws(Okta.Failure) -> Okta.TacAuthenticatorEnrollment
        }
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "authenticator-enrollments/tac"
        HTTP.Body.json(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorId")
        public var authenticatorId: String
        public var profile: Okta.AuthenticatorProfileTacRequest?

        public init(authenticatorId: String, profile: Okta.AuthenticatorProfileTacRequest? = nil) {
            self.authenticatorId = authenticatorId
            self.profile = profile
        }
    }
}
