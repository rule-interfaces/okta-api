public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var v1: OktaContracts.API.Oauth2.V1 { get }
        }
    }
}

extension OktaContracts.API.Oauth2: HTTP.Interface {}
