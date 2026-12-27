public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Meta {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            var user: OktaContracts4.Api.V1.Meta.Types.User { get }
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Types: HTTP.Interface {}
