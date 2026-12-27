public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Integrations.Api.V1.ApiServices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var secrets: OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets { get }
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials: HTTP.Interface {}
