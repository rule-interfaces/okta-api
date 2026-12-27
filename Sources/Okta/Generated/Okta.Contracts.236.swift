public import Okta_Calls_1

extension Okta.Path.Oauth2 {
    public struct V1: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Oauth2 {
    public var v1: Okta.Path.Oauth2.V1 { .init(contract: contract) }
}
