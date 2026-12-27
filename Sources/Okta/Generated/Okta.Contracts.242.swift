public import Okta_Calls_1

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets {
    public struct Catalog: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets {
    public var catalog: Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog { .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId) }
}
