public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1.AuthorizationServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resourceservercredentials: Resourceservercredentials.Interface, Sendable {
        public protocol Interface {
            var keys: OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys { get }
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials: HTTP.Interface {}
