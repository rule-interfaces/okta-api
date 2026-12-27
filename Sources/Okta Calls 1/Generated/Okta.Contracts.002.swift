public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts.API.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppleAppSiteAssociation: AppleAppSiteAssociation.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> JSON
        }
    }
}

extension OktaContracts.API.WellKnown.AppleAppSiteAssociation: HTTP.Interface {}

extension OktaContracts.API.WellKnown.AppleAppSiteAssociation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/apple-app-site-association"
    }
}
