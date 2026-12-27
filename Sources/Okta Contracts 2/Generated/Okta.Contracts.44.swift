public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1.Brands.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignOut: SignOut.Interface, Sendable {
        public protocol Interface {
            var customized: OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized { get }
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut: HTTP.Interface {}
