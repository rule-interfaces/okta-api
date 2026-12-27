public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Revoke: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Revoke.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/privacy/oktaSupport/revoke"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Okta.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Okta.Failure.refusal)
    }
}
