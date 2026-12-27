public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct SubscriptionsStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let notificationType: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func subscriptions(_ notificationType: String) -> Okta.Path.Api.V1.UsersStep.SubscriptionsStep { .init(contract: contract, userId: userId, notificationType: notificationType) }
}

extension Okta.Path.Api.V1.UsersStep.SubscriptionsStep {
    public func get() async throws(Okta.Failure) -> Okta.Subscription { try await self.contract.api.v1.users.subscriptions.get(userId: self.userId, notificationType: self.notificationType) }

    public func subscribe() async throws(Okta.Failure) { try await self.contract.api.v1.users.subscriptions.subscribe(userId: self.userId, notificationType: self.notificationType) }

    public func unsubscribe() async throws(Okta.Failure) { try await self.contract.api.v1.users.subscriptions.unsubscribe(userId: self.userId, notificationType: self.notificationType) }
}
