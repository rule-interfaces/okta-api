public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(appId: String, secretId: String) async throws(Okta.Failure) -> Okta.OAuth2ClientSecret
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/secrets"
        \.secretId
        "lifecycle/deactivate"
    }
}
