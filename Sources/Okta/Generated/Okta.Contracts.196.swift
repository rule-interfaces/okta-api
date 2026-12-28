public import Okta_Calls_1

extension Okta.Path.Api.V1.UsersStep.FactorsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let factorId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.FactorsStep {
    public var lifecycle: Okta.Path.Api.V1.UsersStep.FactorsStep.Lifecycle { .init(contract: contract, userId: userId, factorId: factorId) }
}
