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
public import Okta_Types_1

extension OktaContracts5.Api.V1.Users.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResetPassword: ResetPassword.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(userId: String, _ query: OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword.RequestValues.CallAsFunctionQuery) async throws(Okta.Failure) -> Okta.ResetPasswordToken
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "lifecycle/reset_password"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword.RequestValues.CallAsFunctionQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("sendEmail")
        public var sendEmail: Bool
        @Named("revokeSessions")
        public var revokeSessions: Bool?

        public init(sendEmail: Bool, revokeSessions: Bool? = nil) {
            self.sendEmail = sendEmail
            self.revokeSessions = revokeSessions
        }
    }
}
