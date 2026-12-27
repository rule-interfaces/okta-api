public import Okta_Calls_1

extension Okta.Path.Oauth2.V1 {
    public struct Clients: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Oauth2.V1 {
    public var clients: Okta.Path.Oauth2.V1.Clients { .init(contract: contract) }
}
