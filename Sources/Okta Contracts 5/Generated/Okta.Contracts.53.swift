public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.Users.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate { get }
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Lifecycle: HTTP.Interface {}
