public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public struct Unsuspend: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle {
    public var unsuspend: Okta.Path.Api.V1.UsersStep.Lifecycle.Unsuspend { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Lifecycle.Unsuspend {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.users.lifecycle.unsuspend(userId: self.userId) }
}
