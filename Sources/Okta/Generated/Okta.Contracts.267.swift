public import Okta_Calls_1

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public struct UsersStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.WebauthnRegistration.Api.V1 {
    public func users(_ userId: String) -> Okta.Path.WebauthnRegistration.Api.V1.UsersStep { .init(contract: contract, userId: userId) }
}
