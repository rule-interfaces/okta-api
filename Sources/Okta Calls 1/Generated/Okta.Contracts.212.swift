public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Connections {
    public struct Default: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Connections {
    public var `default`: Okta.Path.Api.V1.AppsStep.Connections.Default { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default {
    public func get() async throws(Okta.Failure) -> Okta.ProvisioningConnectionResponse { try await self.contract.api.v1.apps.connections.`default`.get(appId: self.appId) }

    public func create(
        _ query: OktaContracts1.Api.V1.Apps.Connections.Default.Request.CreateQuery,
        _ request: OktaContracts1.Api.V1.Apps.Connections.Default.Request.CreateBody
    ) async throws(Okta.Failure) -> Okta.ProvisioningConnectionResponse {
        try await self.contract.api.v1.apps.connections.`default`.create(appId: self.appId, query, request)
    }
}
