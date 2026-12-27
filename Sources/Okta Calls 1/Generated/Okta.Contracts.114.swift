import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public struct ResourcesStep: Sendable {
        package let contract: OktaContracts.API
        package let resourceSetIdOrLabel: String
        package let resourceId: String
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public func resources(_ resourceId: String) -> Okta.Path.Api.V1.Iam.ResourceSetsStep.ResourcesStep {
        .init(contract: contract, resourceSetIdOrLabel: resourceSetIdOrLabel, resourceId: resourceId)
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.ResourcesStep {
    public func get() async throws(Okta.Failure) -> Okta.ResourceSetResource {
        try await self.contract.api.v1.iam.resourceSets.resources.get(resourceSetIdOrLabel: self.resourceSetIdOrLabel, resourceId: self.resourceId)
    }

    public func replace(conditions: Okta.ResourceConditions? = nil) async throws(Okta.Failure) -> Okta.ResourceSetResource {
        try await self.contract.api.v1.iam.resourceSets.resources.replace(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            resourceId: self.resourceId,
            OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Replace(conditions: conditions)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.iam.resourceSets.resources.delete(resourceSetIdOrLabel: self.resourceSetIdOrLabel, resourceId: self.resourceId) }
}
