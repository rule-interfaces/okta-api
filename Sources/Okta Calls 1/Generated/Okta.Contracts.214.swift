public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Connections.Default {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default {
    public var lifecycle: Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle { .init(contract: contract, appId: appId) }
}
