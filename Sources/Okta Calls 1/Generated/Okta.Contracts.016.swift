public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(apiServiceId: String, secretId: String) async throws(Okta.Failure) -> Okta.APIServiceIntegrationInstanceSecret
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "integrations/api/v1/api-services"
        \.apiServiceId
        "credentials/secrets"
        \.secretId
        "lifecycle/deactivate"
    }
}
