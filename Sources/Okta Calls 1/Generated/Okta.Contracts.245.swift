import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.AppsStep.Lifecycle.Activate { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.apps.lifecycle.activate(appId: self.appId) }
}
