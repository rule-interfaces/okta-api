import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep.EntitlementsStep {
    public struct Values: Sendable {
        package let contract: OktaContracts.API
        package let bundleId: String
        package let entitlementId: String
    }
}

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep.EntitlementsStep {
    public var values: Okta.Path.Api.V1.Iam.Governance.BundlesStep.EntitlementsStep.Values { .init(contract: contract, bundleId: bundleId, entitlementId: entitlementId) }
}

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep.EntitlementsStep.Values {
    public func get(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> Okta.EntitlementValuesResponse {
        try await self.contract.api.v1.iam.governance.bundles.entitlements.values.get(
            bundleId: self.bundleId,
            entitlementId: self.entitlementId,
            OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values.Request.GetQuery(after: after, limit: limit)
        )
    }
}
