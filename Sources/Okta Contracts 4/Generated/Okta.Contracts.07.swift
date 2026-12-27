public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Idps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var keys: OktaContracts4.Api.V1.Idps.Credentials.Keys { get }
            var csrs: OktaContracts4.Api.V1.Idps.Credentials.Csrs { get }
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials: HTTP.Interface {}
