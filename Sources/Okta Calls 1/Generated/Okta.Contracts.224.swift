public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let csrId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep {
    public var lifecycle: Okta.Path.Api.V1.AppsStep.Credentials.CsrsStep.Lifecycle { .init(contract: contract, appId: appId, csrId: csrId) }
}
