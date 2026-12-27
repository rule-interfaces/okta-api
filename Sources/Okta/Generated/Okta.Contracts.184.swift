public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct ResetFactors: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var resetFactors: Okta.Path.Api.V1.UsersStep.Lifecycle.ResetFactors { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.ResetFactors {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.users.lifecycle.resetFactors(userId: self.userId) }
}
