public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts1.Api.V1.Apps.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Callback: Callback.Interface, Sendable {
        public protocol Interface {
            func create(appName: String, appId: String, _ query: OktaContracts1.Api.V1.Apps.Oauth2.Callback.Request.CreateQuery) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Oauth2.Callback: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Oauth2.Callback.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appName
        \.appId
        "oauth2/callback"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Oauth2.Callback.Request.CreateQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Oauth2.Callback {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Oauth2.Callback.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var code: String?
        public var state: String?

        public init(code: String? = nil, state: String? = nil) {
            self.code = code
            self.state = state
        }
    }
}
