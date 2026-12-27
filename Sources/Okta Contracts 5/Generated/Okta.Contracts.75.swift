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
    public struct Reactivate: Reactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(userId: String, _ query: OktaContracts5.Api.V1.Users.Lifecycle.Reactivate.RequestValues.CallAsFunctionQuery) async throws(Okta.Failure) -> Okta.UserActivationToken
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Reactivate: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Lifecycle.Reactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "lifecycle/reactivate"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Lifecycle.Reactivate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Reactivate {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Reactivate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("sendEmail")
        public var sendEmail: Bool?

        public init(sendEmail: Bool? = nil) {
            self.sendEmail = sendEmail
        }
    }
}
