public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct ExpirePassword: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var expirePassword: Okta.Path.Api.V1.UsersStep.Lifecycle.ExpirePassword { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.ExpirePassword {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.User { try await self.contract.api.v1.users.lifecycle.expirePassword(userId: self.userId) }
}
