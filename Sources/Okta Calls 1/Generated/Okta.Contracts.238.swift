public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct GroupPush: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var groupPush: Okta.Path.Api.V1.AppsStep.GroupPush { .init(contract: contract, appId: appId) }
}
