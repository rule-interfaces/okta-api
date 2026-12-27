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
    public struct SsfConfiguration: SsfConfiguration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.WellKnownSSFMetadata
        }
    }
}

extension OktaContracts.API.WellKnown.SsfConfiguration: HTTP.Interface {}

extension OktaContracts.API.WellKnown.SsfConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/ssf-configuration"
    }
}
