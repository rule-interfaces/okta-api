public import Okta_Calls_1

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets {
    public struct Catalog: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets {
    public var catalog: Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Catalog { .init(contract: contract, groupId: groupId, roleAssignmentId: roleAssignmentId) }
}
