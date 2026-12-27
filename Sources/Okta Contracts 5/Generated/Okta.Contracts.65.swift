import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func delete(userId: String, _ query: OktaContracts5.Api.V1.Users.Sessions.Request.DeleteQuery) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Sessions: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "sessions"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Sessions.Request.DeleteQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Sessions {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("oauthTokens")
        public var oauthTokens: Bool?
        @Named("forgetDevices")
        public var forgetDevices: Bool?

        public init(oauthTokens: Bool? = nil, forgetDevices: Bool? = nil) {
            self.oauthTokens = oauthTokens
            self.forgetDevices = forgetDevices
        }
    }
}
