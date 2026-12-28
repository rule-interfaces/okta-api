public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct Suspend: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var suspend: Okta.Path.Api.V1.UsersStep.Lifecycle.Suspend { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.Suspend {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.users.lifecycle.suspend(userId: self.userId) }
}
