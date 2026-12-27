public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts1.Api.V1.Apps.Sso.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata.Request.GetQuery) async throws(Okta.Failure) -> String
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "sso/saml/metadata"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Okta.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Okta.Failure.refusal)
    }
}

extension OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var kid: String

        public init(kid: String) {
            self.kid = kid
        }
    }
}
