public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep.FactorsStep.Lifecycle {
    public struct Activate: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let factorId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.FactorsStep.Lifecycle {
    public var activate: Okta.Path.Api.V1.UsersStep.FactorsStep.Lifecycle.Activate { .init(contract: contract, userId: userId, factorId: factorId) }
}

extension Okta.Path.Api.V1.UsersStep.FactorsStep.Lifecycle.Activate {
    public func callAsFunction(_ request: Okta.UserFactorActivateRequest) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate.Reply.CallAsFunction {
        try await self.contract.api.v1.users.factors.lifecycle.activate(userId: self.userId, factorId: self.factorId, request)
    }
}
