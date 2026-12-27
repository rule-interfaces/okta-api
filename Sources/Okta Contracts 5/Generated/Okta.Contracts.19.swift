public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var refresh: OktaContracts5.Api.V1.Sessions.Lifecycle.Refresh { get }
        }
    }
}

extension OktaContracts5.Api.V1.Sessions.Lifecycle: HTTP.Interface {}
