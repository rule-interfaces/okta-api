import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle {
    public var activate: Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle.Activate { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default.Lifecycle.Activate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.apps.connections.`default`.lifecycle.activate(appId: self.appId) }
}
