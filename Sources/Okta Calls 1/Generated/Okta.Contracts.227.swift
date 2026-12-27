public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials.JwksStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let keyId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.JwksStep {
    public var lifecycle: Okta.Path.Api.V1.AppsStep.Credentials.JwksStep.Lifecycle { .init(contract: contract, appId: appId, keyId: keyId) }
}
