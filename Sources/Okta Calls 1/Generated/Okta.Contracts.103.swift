import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep {
    public struct Entitlements: Sendable {
        package let contract: OktaContracts.API
        package let bundleId: String
    }
}

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep {
    public var entitlements: Okta.Path.Api.V1.Iam.Governance.BundlesStep.Entitlements { .init(contract: contract, bundleId: bundleId) }
}

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep.Entitlements {
    public func get(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> Okta.BundleEntitlementsResponse {
        try await self.contract.api.v1.iam.governance.bundles.entitlements.get(
            bundleId: self.bundleId,
            OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Request.GetQuery(after: after, limit: limit)
        )
    }
}
