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
    public struct ExpirePasswordWithTempPassword: ExpirePasswordWithTempPassword.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword.RequestValues.CallAsFunctionQuery
            ) async throws(Okta.Failure) -> Okta.TempPassword2
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "lifecycle/expire_password_with_temp_password"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword.RequestValues.CallAsFunctionQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("revokeSessions")
        public var revokeSessions: Bool?

        public init(revokeSessions: Bool? = nil) {
            self.revokeSessions = revokeSessions
        }
    }
}
