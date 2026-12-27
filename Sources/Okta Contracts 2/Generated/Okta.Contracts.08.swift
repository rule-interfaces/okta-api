public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1.AuthorizationServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var keys: OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys { get }
            var lifecycle: OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle { get }
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials: HTTP.Interface {}
