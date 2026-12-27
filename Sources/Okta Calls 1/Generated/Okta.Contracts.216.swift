import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle.Deactivate { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.apps.connections.`default`.lifecycle.deactivate(appId: self.appId) }
}
