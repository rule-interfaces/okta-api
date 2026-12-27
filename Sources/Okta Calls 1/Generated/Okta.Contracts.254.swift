import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep {
    public struct FederatedClaimsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let claimId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func federatedClaims(_ claimId: String) -> Okta.Path.Api.V1.AppsStep.FederatedClaimsStep { .init(contract: contract, appId: appId, claimId: claimId) }
}

extension Okta.Path.Api.V1.AppsStep.FederatedClaimsStep {
    public func get() async throws(Okta.Failure) -> Okta.FederatedClaimRequestBody { try await self.contract.api.v1.apps.federatedClaims.get(appId: self.appId, claimId: self.claimId) }

    public func replace(created: String? = nil, expression: String? = nil, id: String? = nil, lastUpdated: String? = nil, name: String? = nil) async throws(Okta.Failure) -> Okta.FederatedClaim {
        try await self.contract.api.v1.apps.federatedClaims.replace(
            appId: self.appId,
            claimId: self.claimId,
            OktaContracts1.Api.V1.Apps.FederatedClaims.Request.Replace(created: created, expression: expression, id: id, lastUpdated: lastUpdated, name: name)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.federatedClaims.delete(appId: self.appId, claimId: self.claimId) }
}
