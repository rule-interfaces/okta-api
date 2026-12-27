public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts4.Api.V1.Org.Privacy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aerial: Aerial.Interface, Sendable {
        public protocol Interface {
            var grant: OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant { get }
            var revoke: OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke { get }
            func get() async throws(Okta.Failure) -> Okta.OrgAerialConsentDetails
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/privacy/aerial"
    }
}
