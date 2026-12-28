public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct Unlock: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var unlock: Okta.Path.Api.V1.UsersStep.Lifecycle.Unlock { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.Unlock {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.users.lifecycle.unlock(userId: self.userId) }
}
