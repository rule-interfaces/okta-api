public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts.API.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssetlinksJson: AssetlinksJson.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [JSON]
        }
    }
}

extension OktaContracts.API.WellKnown.AssetlinksJson: HTTP.Interface {}

extension OktaContracts.API.WellKnown.AssetlinksJson.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/assetlinks.json"
    }
}
