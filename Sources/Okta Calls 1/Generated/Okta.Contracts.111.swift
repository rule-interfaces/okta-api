import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public struct BindingsStep: Sendable {
        package let contract: OktaContracts.API
        package let resourceSetIdOrLabel: String
        package let roleIdOrLabel: String
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public func bindings(_ roleIdOrLabel: String) -> Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep {
        .init(contract: contract, resourceSetIdOrLabel: resourceSetIdOrLabel, roleIdOrLabel: roleIdOrLabel)
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep {
    public func get() async throws(Okta.Failure) -> Okta.ResourceSetBindingResponse {
        try await self.contract.api.v1.iam.resourceSets.bindings.get(resourceSetIdOrLabel: self.resourceSetIdOrLabel, roleIdOrLabel: self.roleIdOrLabel)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.iam.resourceSets.bindings.delete(resourceSetIdOrLabel: self.resourceSetIdOrLabel, roleIdOrLabel: self.roleIdOrLabel)
    }
}
