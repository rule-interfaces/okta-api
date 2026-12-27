public import Okta_Calls_1

extension Okta.Path.Api.V1.UsersStep {
    public struct Credentials: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var credentials: Okta.Path.Api.V1.UsersStep.Credentials { .init(contract: contract, userId: userId) }
}
