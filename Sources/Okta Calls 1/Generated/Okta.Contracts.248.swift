public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct Sso: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var sso: Okta.Path.Api.V1.AppsStep.Sso { .init(contract: contract, appId: appId) }
}
