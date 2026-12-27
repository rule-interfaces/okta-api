public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts.API.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OktaOrganization: OktaOrganization.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.WellKnownOrgMetadata
        }
    }
}

extension OktaContracts.API.WellKnown.OktaOrganization: HTTP.Interface {}

extension OktaContracts.API.WellKnown.OktaOrganization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/okta-organization"
    }
}
