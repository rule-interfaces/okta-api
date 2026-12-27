public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle { get }
            func list(apiServiceId: String) async throws(Okta.Failure) -> [Okta.APIServiceIntegrationInstanceSecret]
            func create(apiServiceId: String) async throws(Okta.Failure) -> Okta.APIServiceIntegrationInstanceSecret
            func delete(apiServiceId: String, secretId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets: HTTP.Interface {}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "integrations/api/v1/api-services"
        \.apiServiceId
        "credentials/secrets"
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "integrations/api/v1/api-services"
        \.apiServiceId
        "credentials/secrets"
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "integrations/api/v1/api-services"
        \.apiServiceId
        "credentials/secrets"
        \.secretId
    }
}
