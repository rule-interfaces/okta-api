public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Meta: Meta.Interface, Sendable {
        public protocol Interface {
            var schemas: OktaContracts4.Api.V1.Meta.Schemas { get }
            var types: OktaContracts4.Api.V1.Meta.Types { get }
            var uischemas: OktaContracts4.Api.V1.Meta.Uischemas { get }
        }
    }
}

extension OktaContracts4.Api.V1.Meta: HTTP.Interface {}
