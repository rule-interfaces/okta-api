import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct InterclientAllowedAppsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let allowedAppId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func interclientAllowedApps(_ allowedAppId: String) -> Okta.Path.Api.V1.AppsStep.InterclientAllowedAppsStep { .init(contract: contract, appId: appId, allowedAppId: allowedAppId) }
}

extension Okta.Path.Api.V1.AppsStep.InterclientAllowedAppsStep {
    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.interclientAllowedApps.delete(appId: self.appId, allowedAppId: self.allowedAppId) }
}
