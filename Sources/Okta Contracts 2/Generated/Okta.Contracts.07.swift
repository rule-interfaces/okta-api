public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var keyRotate: OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate { get }
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle: HTTP.Interface {}
