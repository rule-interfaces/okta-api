public import Okta_Calls_1

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets {
    public struct Catalog: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets {
    public var catalog: Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId) }
}
