public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct Policies: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var policies: Okta.Path.Api.V1.AppsStep.Policies { .init(contract: contract, appId: appId) }
}
