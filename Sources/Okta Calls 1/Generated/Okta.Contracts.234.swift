import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let secretId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep.Lifecycle.Deactivate { .init(contract: contract, appId: appId, secretId: secretId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OAuth2ClientSecret {
        try await self.contract.api.v1.apps.credentials.secrets.lifecycle.deactivate(appId: self.appId, secretId: self.secretId)
    }
}
