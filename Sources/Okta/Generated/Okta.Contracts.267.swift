public import Okta_Calls_1

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public var users: Okta.Path.WebauthnRegistration.Api.V1.Users { .init(contract: contract) }
}
