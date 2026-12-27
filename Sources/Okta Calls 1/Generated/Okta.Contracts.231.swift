import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct SecretsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let secretId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public func secrets(_ secretId: String) -> Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep { .init(contract: contract, appId: appId, secretId: secretId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep {
    public func get() async throws(Okta.Failure) -> Okta.OAuth2ClientSecret { try await self.contract.api.v1.apps.credentials.secrets.get(appId: self.appId, secretId: self.secretId) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.credentials.secrets.delete(appId: self.appId, secretId: self.secretId) }
}
