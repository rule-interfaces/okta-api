public import Okta_Calls_1

extension Okta.Path.WebauthnRegistration {
    public struct Api: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WebauthnRegistration {
    public var api: Okta.Path.WebauthnRegistration.Api { .init(contract: contract) }
}
