public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Org.Preferences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HideEndUserFooter: HideEndUserFooter.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Okta.Failure) -> Okta.OrgPreferences
        }
    }
}

extension OktaContracts4.Api.V1.Org.Preferences.HideEndUserFooter: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Preferences.HideEndUserFooter.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/preferences/hideEndUserFooter"
    }
}
