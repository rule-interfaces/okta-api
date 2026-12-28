public import Okta_Calls_1

extension Okta.Path.Api.V1.UsersStep {
    public struct ClientsStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let clientId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func clients(_ clientId: String) -> Okta.Path.Api.V1.UsersStep.ClientsStep { .init(contract: contract, userId: userId, clientId: clientId) }
}
