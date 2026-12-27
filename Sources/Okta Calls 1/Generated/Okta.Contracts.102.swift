import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.Governance {
    public struct BundlesStep: Sendable {
        package let contract: OktaContracts.API
        package let bundleId: String
    }
}

extension Okta.Path.Api.V1.Iam.Governance {
    public func bundles(_ bundleId: String) -> Okta.Path.Api.V1.Iam.Governance.BundlesStep { .init(contract: contract, bundleId: bundleId) }
}

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep {
    public func get() async throws(Okta.Failure) -> Okta.GovernanceBundle { try await self.contract.api.v1.iam.governance.bundles.get(bundleId: self.bundleId) }

    public func replace(description: String? = nil, entitlements: [Okta.IAMBundleEntitlement]? = nil, name: String? = nil) async throws(Okta.Failure) -> Okta.GovernanceBundle {
        try await self.contract.api.v1.iam.governance.bundles.replace(
            bundleId: self.bundleId,
            OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.Replace(description: description, entitlements: entitlements, name: name)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.iam.governance.bundles.delete(bundleId: self.bundleId) }
}
