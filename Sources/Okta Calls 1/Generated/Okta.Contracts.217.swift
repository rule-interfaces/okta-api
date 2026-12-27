public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct Credentials: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var credentials: Okta.Path.Api.V1.AppsStep.Credentials { .init(contract: contract, appId: appId) }
}
