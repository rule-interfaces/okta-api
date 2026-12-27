public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var error: OktaContracts2.Api.V1.Brands.Pages.Error { get }
            var signIn: OktaContracts2.Api.V1.Brands.Pages.SignIn { get }
            var signOut: OktaContracts2.Api.V1.Brands.Pages.SignOut { get }
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages: HTTP.Interface {}
