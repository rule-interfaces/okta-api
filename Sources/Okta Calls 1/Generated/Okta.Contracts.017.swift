public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Activate { get }
            var deactivate: OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle: HTTP.Interface {}
