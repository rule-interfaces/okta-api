public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var email: OktaContracts2.Api.V1.Brands.Templates.Email { get }
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates: HTTP.Interface {}
