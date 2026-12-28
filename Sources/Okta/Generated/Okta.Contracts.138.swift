public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.RolesStep {
    public struct SubscriptionsStep: Sendable {
        package let contract: OktaContracts.API
        package let roleRef: String
        package let notificationType: String
    }
}

extension Okta.Path.Api.V1.RolesStep {
    public func subscriptions(_ notificationType: String) -> Okta.Path.Api.V1.RolesStep.SubscriptionsStep { .init(contract: contract, roleRef: roleRef, notificationType: notificationType) }
}

extension Okta.Path.Api.V1.RolesStep.SubscriptionsStep {
    public func get() async throws(Okta.Failure) -> Okta.Subscription { try await self.contract.api.v1.roles.subscriptions.get(roleRef: self.roleRef, notificationType: self.notificationType) }

    public func subscribe() async throws(Okta.Failure) { try await self.contract.api.v1.roles.subscriptions.subscribe(roleRef: self.roleRef, notificationType: self.notificationType) }

    public func unsubscribe() async throws(Okta.Failure) { try await self.contract.api.v1.roles.subscriptions.unsubscribe(roleRef: self.roleRef, notificationType: self.notificationType) }
}
