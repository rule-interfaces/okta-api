public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var csrs: OktaContracts1.Api.V1.Apps.Credentials.Csrs { get }
            var jwks: OktaContracts1.Api.V1.Apps.Credentials.Jwks { get }
            var keys: OktaContracts1.Api.V1.Apps.Credentials.Keys { get }
            var secrets: OktaContracts1.Api.V1.Apps.Credentials.Secrets { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials: HTTP.Interface {}
