public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var subscriptions: OktaContracts5.Api.V1.Roles.Subscriptions { get }
        }
    }
}

extension OktaContracts5.Api.V1.Roles: HTTP.Interface {}
