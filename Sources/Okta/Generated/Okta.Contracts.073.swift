public import Okta_Calls_1

extension Okta.Path.Api.V1.GroupsStep.RolesStep {
    public struct Targets: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep.RolesStep {
    public var targets: Okta.Path.Api.V1.GroupsStep.RolesStep.Targets { .init(contract: contract, groupId: groupId, roleAssignmentId: roleAssignmentId) }
}
