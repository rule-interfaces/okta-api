import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public struct Resources: Sendable {
        package let contract: OktaContracts.API
        package let resourceSetIdOrLabel: String
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public var resources: Okta.Path.Api.V1.Iam.ResourceSetsStep.Resources { .init(contract: contract, resourceSetIdOrLabel: resourceSetIdOrLabel) }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.Resources {
    public func get(after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> Okta.ResourceSetResources {
        try await self.contract.api.v1.iam.resourceSets.resources.get(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.GetResourceSetIdOrLabelQuery(after: after, limit: limit)
        )
    }

    public func create(conditions: Okta.ResourceConditions, resourceOrnOrUrl: String) async throws(Okta.Failure) -> Okta.ResourceSetResource {
        try await self.contract.api.v1.iam.resourceSets.resources.create(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Create(conditions: conditions, resourceOrnOrUrl: resourceOrnOrUrl)
        )
    }

    public func update(additions: [String]? = nil) async throws(Okta.Failure) -> Okta.ResourceSet {
        try await self.contract.api.v1.iam.resourceSets.resources.update(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Update(additions: additions)
        )
    }
}
