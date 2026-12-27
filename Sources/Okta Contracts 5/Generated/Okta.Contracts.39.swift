import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthenticatorEnrollments: AuthenticatorEnrollments.Interface, Sendable {
        public protocol Interface {
            var phone: OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone { get }
            var tac: OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac { get }
            func get(userId: String, _ query: OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request.GetUserIdQuery) async throws(Okta.Failure) -> Okta.AuthenticatorEnrollment
            func get(
                userId: String,
                enrollmentId: String,
                _ query: OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request.GetUserIdEnrollmentIdQuery
            ) async throws(Okta.Failure) -> Okta.AuthenticatorEnrollment
            func delete(userId: String, enrollmentId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.GetUserIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "authenticator-enrollments"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request.GetUserIdQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.GetUserIdEnrollmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "authenticator-enrollments"
        \.enrollmentId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request.GetUserIdEnrollmentIdQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "authenticator-enrollments"
        \.enrollmentId
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUserIdQuery: Hashable, Sendable, Form.Coded {
        @Named("discloseIdentifiers")
        public var discloseIdentifiers: [String]?

        public init(discloseIdentifiers: [String]? = nil) {
            self.discloseIdentifiers = discloseIdentifiers
        }
    }
}

extension OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUserIdEnrollmentIdQuery: Hashable, Sendable, Form.Coded {
        @Named("discloseIdentifiers")
        public var discloseIdentifiers: [String]?

        public init(discloseIdentifiers: [String]? = nil) {
            self.discloseIdentifiers = discloseIdentifiers
        }
    }
}
