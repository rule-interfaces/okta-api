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
public import Okta_Types
public import Okta_Types_2

extension OktaContracts.API.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppAuthenticatorConfiguration: AppAuthenticatorConfiguration.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts.API.WellKnown.AppAuthenticatorConfiguration.Request.ListQuery) async throws(Okta.Failure) -> [Okta.WellKnownAppAuthenticatorConfiguration]
        }
    }
}

extension OktaContracts.API.WellKnown.AppAuthenticatorConfiguration: HTTP.Interface {}

extension OktaContracts.API.WellKnown.AppAuthenticatorConfiguration.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/app-authenticator-configuration"
        HTTP.Query.form(OktaContracts.API.WellKnown.AppAuthenticatorConfiguration.Request.ListQuery.self)
    }
}

extension OktaContracts.API.WellKnown.AppAuthenticatorConfiguration {
    public enum Request {}
}

extension OktaContracts.API.WellKnown.AppAuthenticatorConfiguration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("oauthClientId")
        public var oauthClientId: String

        public init(oauthClientId: String) {
            self.oauthClientId = oauthClientId
        }
    }
}
