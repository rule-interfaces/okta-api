public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands.Pages.SignIn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String) async throws(Okta.Failure) -> Okta.SignInPage
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Default: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "pages/sign-in/default"
    }
}
