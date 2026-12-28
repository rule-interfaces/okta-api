public import Okta_Calls_1

extension Okta.Path.Oauth2.V1 {
    public struct ClientsStep: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
    }
}

extension Okta.Path.Oauth2.V1 {
    public func clients(_ clientId: String) -> Okta.Path.Oauth2.V1.ClientsStep { .init(contract: contract, clientId: clientId) }
}
