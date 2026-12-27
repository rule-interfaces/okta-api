import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep {
    public struct MembersStep: Sendable {
        package let contract: OktaContracts.API
        package let resourceSetIdOrLabel: String
        package let roleIdOrLabel: String
        package let memberId: String
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep {
    public func members(_ memberId: String) -> Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep.MembersStep {
        .init(contract: contract, resourceSetIdOrLabel: resourceSetIdOrLabel, roleIdOrLabel: roleIdOrLabel, memberId: memberId)
    }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep.BindingsStep.MembersStep {
    public func get() async throws(Okta.Failure) -> Okta.ResourceSetBindingMember {
        try await self.contract.api.v1.iam.resourceSets.bindings.members.get(resourceSetIdOrLabel: self.resourceSetIdOrLabel, roleIdOrLabel: self.roleIdOrLabel, memberId: self.memberId)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.iam.resourceSets.bindings.members.delete(resourceSetIdOrLabel: self.resourceSetIdOrLabel, roleIdOrLabel: self.roleIdOrLabel, memberId: self.memberId)
    }
}
