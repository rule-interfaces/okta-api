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
    public struct ChangePassword: ChangePassword.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues.CallAsFunctionQuery,
                _ request: OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues.CallAsFunction
            ) async throws(Okta.Failure) -> Okta.UserCredentials
        }
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ChangePassword: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Credentials.ChangePassword.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "credentials/change_password"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ChangePassword {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var strict: Bool?

        public init(strict: Bool? = nil) {
            self.strict = strict
        }
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ChangePassword.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("newPassword")
        public var newPassword: Okta.PasswordCredential?
        @Named("oldPassword")
        public var oldPassword: Okta.PasswordCredential?
        @Named("revokeSessions")
        public var revokeSessions: Bool?

        public init(newPassword: Okta.PasswordCredential? = nil, oldPassword: Okta.PasswordCredential? = nil, revokeSessions: Bool? = nil) {
            self.newPassword = newPassword
            self.oldPassword = oldPassword
            self.revokeSessions = revokeSessions
        }
    }
}
