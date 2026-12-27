import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.Governance {
    public struct Bundles: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam.Governance {
    public var bundles: Okta.Path.Api.V1.Iam.Governance.Bundles { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Iam.Governance.Bundles {
    public func get(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> Okta.GovernanceBundlesResponse {
        try await self.contract.api.v1.iam.governance.bundles.get(OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.GetQuery(after: after, limit: limit))
    }

    public func create(description: String? = nil, entitlements: [Okta.IAMBundleEntitlement]? = nil, name: String? = nil) async throws(Okta.Failure) -> Okta.GovernanceBundle {
        try await self.contract.api.v1.iam.governance.bundles.create(OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.Create(description: description, entitlements: entitlements, name: name))
    }
}
