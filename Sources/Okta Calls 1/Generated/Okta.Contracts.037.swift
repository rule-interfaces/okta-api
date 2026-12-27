public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts.API.Security.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityEvents: SecurityEvents.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [Byte]) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.Security.Api.V1.SecurityEvents: HTTP.Interface {}

extension OktaContracts.API.Security.Api.V1.SecurityEvents.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "security/api/v1/security-events"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "secevent+jwt"))
    }
}
