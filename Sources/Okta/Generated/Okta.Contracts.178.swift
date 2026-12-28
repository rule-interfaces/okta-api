public import Okta_Calls_1

extension Okta.Path.Api.V1.UsersStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var lifecycle: Okta.Path.Api.V1.UsersStep.Lifecycle { .init(contract: contract, userId: userId) }
}
