public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct Connections: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var connections: Okta.Path.Api.V1.AppsStep.Connections { .init(contract: contract, appId: appId) }
}
