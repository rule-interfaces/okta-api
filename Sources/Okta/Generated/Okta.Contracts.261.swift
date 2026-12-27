public import Okta_Calls_1

extension Okta.Path.WebauthnRegistration.Api {
    public struct V1: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WebauthnRegistration.Api {
    public var v1: Okta.Path.WebauthnRegistration.Api.V1 { .init(contract: contract) }
}
