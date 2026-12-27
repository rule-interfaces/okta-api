import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep.Connections.Default {
    public struct Jwks: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default {
    public var jwks: Okta.Path.Api.V1.AppsStep.Connections.Default.Jwks { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Connections.Default.Jwks {
    public func get() async throws(Okta.Failure) -> Okta.AppConnectionUserProvisionJWKResponse { try await self.contract.api.v1.apps.connections.`default`.jwks.get(appId: self.appId) }
}
