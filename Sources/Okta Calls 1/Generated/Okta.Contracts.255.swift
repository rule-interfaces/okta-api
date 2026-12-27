import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct GrantsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let grantId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func grants(_ grantId: String) -> Okta.Path.Api.V1.AppsStep.GrantsStep { .init(contract: contract, appId: appId, grantId: grantId) }
}

extension Okta.Path.Api.V1.AppsStep.GrantsStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.OAuth2ScopeConsentGrant {
        try await self.contract.api.v1.apps.grants.get(appId: self.appId, grantId: self.grantId, OktaContracts1.Api.V1.Apps.Grants.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.grants.delete(appId: self.appId, grantId: self.grantId) }
}
