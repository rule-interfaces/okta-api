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

extension OktaContracts5.Api.V1.Users.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForgotPassword: ForgotPassword.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Credentials.ForgotPassword.RequestValues.CallAsFunctionQuery
            ) async throws(Okta.Failure) -> Okta.ForgotPasswordResponse
        }
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPassword: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPassword.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "credentials/forgot_password"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Credentials.ForgotPassword.RequestValues.CallAsFunctionQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPassword {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPassword.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("sendEmail")
        public var sendEmail: Bool?

        public init(sendEmail: Bool? = nil) {
            self.sendEmail = sendEmail
        }
    }
}
