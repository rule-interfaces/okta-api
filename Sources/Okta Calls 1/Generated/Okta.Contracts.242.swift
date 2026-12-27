import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep {
    public struct InterclientAllowedApps: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var interclientAllowedApps: Okta.Path.Api.V1.AppsStep.InterclientAllowedApps { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.InterclientAllowedApps {
    public func list() async throws(Okta.Failure) -> [String] { try await self.contract.api.v1.apps.interclientAllowedApps.list(appId: self.appId) }

    public func create(id: String? = nil) async throws(Okta.Failure) -> Okta.InterclientTrustMapping {
        try await self.contract.api.v1.apps.interclientAllowedApps.create(appId: self.appId, OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Request.Create(id: id))
    }
}
