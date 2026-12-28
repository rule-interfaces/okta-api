public import Okta_Calls_1

extension Okta.Path {
    public struct Oauth2: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var oauth2: Okta.Path.Oauth2 { .init(contract: contract) }
}
