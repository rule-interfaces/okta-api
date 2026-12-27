import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForgotPasswordRecoveryQuestion: ForgotPasswordRecoveryQuestion.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunctionQuery,
                _ request: OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunction
            ) async throws(Okta.Failure) -> Okta.UserCredentials
        }
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "credentials/forgot_password_recovery_question"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("sendEmail")
        public var sendEmail: Bool?

        public init(sendEmail: Bool? = nil) {
            self.sendEmail = sendEmail
        }
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var password: Okta.PasswordCredential?
        public var provider: Okta.AuthenticationProvider?
        public var recoveryQuestion: Okta.RecoveryQuestionCredential?

        public init(password: Okta.PasswordCredential? = nil, provider: Okta.AuthenticationProvider? = nil, recoveryQuestion: Okta.RecoveryQuestionCredential? = nil) {
            self.password = password
            self.provider = provider
            self.recoveryQuestion = recoveryQuestion
        }
    }
}
