import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public struct Bindings: Sendable {
        package let contract: OktaContracts.API
        package let resourceSetIdOrLabel: String
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public var bindings: Okta.Path.Api.V1.Iam.ResourceSetsStep.Bindings { .init(contract: contract, resourceSetIdOrLabel: resourceSetIdOrLabel) }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.Bindings {
    public func get(after: String? = nil) async throws(Okta.Failure) -> Okta.ResourceSetBindings {
        try await self.contract.api.v1.iam.resourceSets.bindings.get(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request.GetResourceSetIdOrLabelQuery(after: after)
        )
    }

    public func create(members: [String]? = nil, role: String? = nil) async throws(Okta.Failure) -> Okta.ResourceSetBindingEditResponse {
        try await self.contract.api.v1.iam.resourceSets.bindings.create(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request.Create(members: members, role: role)
        )
    }
}
