public import Okta_Calls_1

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep {
    public struct Targets: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep {
    public var targets: Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets { .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId) }
}
