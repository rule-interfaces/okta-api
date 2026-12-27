public import Okta_Types

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep {
    public struct EntitlementsStep: Sendable {
        package let contract: OktaContracts.API
        package let bundleId: String
        package let entitlementId: String
    }
}

extension Okta.Path.Api.V1.Iam.Governance.BundlesStep {
    public func entitlements(_ entitlementId: String) -> Okta.Path.Api.V1.Iam.Governance.BundlesStep.EntitlementsStep { .init(contract: contract, bundleId: bundleId, entitlementId: entitlementId) }
}
