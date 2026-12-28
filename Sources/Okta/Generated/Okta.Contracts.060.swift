public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.EventHooksStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let eventHookId: String
    }
}

extension Okta.Path.Api.V1.EventHooksStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.EventHooksStep.Lifecycle.Deactivate { .init(contract: contract, eventHookId: eventHookId) }
}

extension Okta.Path.Api.V1.EventHooksStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.EventHook { try await self.contract.api.v1.eventHooks.lifecycle.deactivate(eventHookId: self.eventHookId) }
}
