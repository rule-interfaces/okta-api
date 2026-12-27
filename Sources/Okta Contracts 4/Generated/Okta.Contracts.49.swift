public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preferences: Preferences.Interface, Sendable {
        public protocol Interface {
            var hideEndUserFooter: OktaContracts4.Api.V1.Org.Preferences.HideEndUserFooter { get }
            var showEndUserFooter: OktaContracts4.Api.V1.Org.Preferences.ShowEndUserFooter { get }
            func get() async throws(Okta.Failure) -> Okta.OrgPreferences
        }
    }
}

extension OktaContracts4.Api.V1.Org.Preferences: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Preferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/preferences"
    }
}
