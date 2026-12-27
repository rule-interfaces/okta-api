public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts1.Api.V1.ApiTokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            func delete() async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.ApiTokens.Current: HTTP.Interface {}

extension OktaContracts1.Api.V1.ApiTokens.Current.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/api-tokens/current"
    }
}
