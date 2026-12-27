public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let secretId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep {
    public var lifecycle: Okta.Path.Api.V1.AppsStep.Credentials.SecretsStep.Lifecycle { .init(contract: contract, appId: appId, secretId: secretId) }
}
