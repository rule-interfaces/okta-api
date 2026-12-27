public import Okta_Calls_1

extension Okta.Path {
    public struct WebauthnRegistration: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var webauthnRegistration: Okta.Path.WebauthnRegistration { .init(contract: contract) }
}
