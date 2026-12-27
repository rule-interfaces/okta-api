import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep {
    public struct Members: Sendable {
        package let contract: OktaContracts.API
        package let resourceSetIdOrLabel: String
        package let roleIdOrLabel: String
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep {
    public var members: Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep.Members { .init(contract: contract, resourceSetIdOrLabel: resourceSetIdOrLabel, roleIdOrLabel: roleIdOrLabel) }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep.Members {
    public func get(after: String? = nil) async throws(Okta.Failure) -> Okta.ResourceSetBindingMembers {
        try await self.contract.api.v1.iam.resourceSets.bindings.members.get(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            roleIdOrLabel: self.roleIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request.GetResourceSetIdOrLabelRoleIdOrLabelQuery(after: after)
        )
    }

    public func update(additions: [String]? = nil) async throws(Okta.Failure) -> Okta.ResourceSetBindingEditResponse {
        try await self.contract.api.v1.iam.resourceSets.bindings.members.update(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            roleIdOrLabel: self.roleIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request.Update(additions: additions)
        )
    }
}
