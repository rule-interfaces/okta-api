public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.RolesStep {
    public struct Subscriptions: Sendable {
        package let contract: OktaContracts.API
        package let roleRef: String
    }
}

extension Okta.Path.Api.V1.RolesStep {
    public var subscriptions: Okta.Path.Api.V1.RolesStep.Subscriptions { .init(contract: contract, roleRef: roleRef) }
}

extension Okta.Path.Api.V1.RolesStep.Subscriptions {
    public func list() async throws(Okta.Failure) -> [Okta.Subscription] { try await self.contract.api.v1.roles.subscriptions.list(roleRef: self.roleRef) }
}
