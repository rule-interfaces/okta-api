public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts4.Api.V1.Idps.Credentials.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Active: Active.Interface, Sendable {
        public protocol Interface {
            func list(idpId: String) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Okta.IdPKeyCredential]?>
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Active: HTTP.Interface {}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Active.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps"
        \.idpId
        "credentials/keys/active"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<[Okta.IdPKeyCredential].Codec>>>, Okta.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON([Okta.IdPKeyCredential].coder))), or: Okta.Failure.refusal)
    }
}
