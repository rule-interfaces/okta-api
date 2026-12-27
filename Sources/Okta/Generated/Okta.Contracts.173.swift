public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct Subscriptions: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var subscriptions: Okta.Path.Api.V1.UsersStep.Subscriptions { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Subscriptions {
    public func list() async throws(Okta.Failure) -> [Okta.Subscription] { try await self.contract.api.v1.users.subscriptions.list(userId: self.userId) }
}
