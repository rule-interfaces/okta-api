import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AppsStep.Lifecycle.Deactivate { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.apps.lifecycle.deactivate(appId: self.appId) }
}
