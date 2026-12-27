public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebauthnRegistration: WebauthnRegistration.Interface, Sendable {
        public protocol Interface {
            var api: OktaContracts.API.WebauthnRegistration.Api { get }
        }
    }
}

extension OktaContracts.API.WebauthnRegistration: HTTP.Interface {}
