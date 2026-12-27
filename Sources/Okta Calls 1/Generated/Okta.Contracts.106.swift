import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam {
    public struct ResourceSets: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam {
    public var resourceSets: Okta.Path.Api.V1.Iam.ResourceSets { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Iam.ResourceSets {
    public func get(after: String? = nil) async throws(Okta.Failure) -> Okta.ResourceSets {
        try await self.contract.api.v1.iam.resourceSets.get(OktaContracts3.Api.V1.Iam.ResourceSets.Request.GetQuery(after: after))
    }

    public func create(description: String, label: String, resources: [String]) async throws(Okta.Failure) -> Okta.ResourceSet {
        try await self.contract.api.v1.iam.resourceSets.create(OktaContracts3.Api.V1.Iam.ResourceSets.Request.Create(description: description, label: label, resources: resources))
    }
}
