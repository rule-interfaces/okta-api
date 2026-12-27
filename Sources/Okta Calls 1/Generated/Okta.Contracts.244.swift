public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var lifecycle: Okta.Path.Api.V1.AppsStep.Lifecycle { .init(contract: contract, appId: appId) }
}
