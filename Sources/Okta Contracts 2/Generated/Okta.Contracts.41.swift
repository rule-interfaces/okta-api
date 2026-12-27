public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts2.Api.V1.Brands.Pages.SignIn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WidgetVersions: WidgetVersions.Interface, Sendable {
        public protocol Interface {
            func list(brandId: String) async throws(Okta.Failure) -> [String]
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.WidgetVersions: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.WidgetVersions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "pages/sign-in/widget-versions"
    }
}
