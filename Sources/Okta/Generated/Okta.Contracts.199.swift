public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.FactorsStep {
    public struct TransactionsStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let factorId: String
        package let transactionId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.FactorsStep {
    public func transactions(_ transactionId: String) -> Okta.Path.Api.V1.UsersStep.FactorsStep.TransactionsStep {
        .init(contract: contract, userId: userId, factorId: factorId, transactionId: transactionId)
    }
}

extension Okta.Path.Api.V1.UsersStep.FactorsStep.TransactionsStep {
    public func get() async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Transactions.Reply.Get {
        try await self.contract.api.v1.users.factors.transactions.get(userId: self.userId, factorId: self.factorId, transactionId: self.transactionId)
    }
}
