public import Okta_Calls_1

extension Okta.Path.Api.V1.UsersStep.FactorsStep {
    public struct Transactions: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let factorId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.FactorsStep {
    public var transactions: Okta.Path.Api.V1.UsersStep.FactorsStep.Transactions { .init(contract: contract, userId: userId, factorId: factorId) }
}
